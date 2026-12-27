REPORT zexport_cds.

PARAMETERS: p_super TYPE devclass DEFAULT 'ZFIORI' OBLIGATORY.

DATA: lt_out  TYPE STANDARD TABLE OF string,
      lv_file TYPE string.

SELECT t~devclass, d~ddlname, d~source
  FROM ddddlsrc AS d
  INNER JOIN tadir AS t
    ON t~obj_name = d~ddlname
  INNER JOIN tdevc AS p
    ON p~devclass = t~devclass
  WHERE t~pgmid    = 'R3TR'
    AND t~object   = 'DDLS'
    AND ( p~parentcl = @p_super OR t~devclass = @p_super )
    AND d~as4local = 'A'
  ORDER BY t~devclass, d~ddlname
  INTO TABLE @DATA(lt_cds).

LOOP AT lt_cds INTO DATA(ls_cds).
  APPEND '==================================================' TO lt_out.
  APPEND |PACKAGE: { ls_cds-devclass } - CDS VIEW: { ls_cds-ddlname }| TO lt_out.
  APPEND '==================================================' TO lt_out.
  APPEND ls_cds-source TO lt_out.
  APPEND '' TO lt_out.
ENDLOOP.

lv_file = 'C:\temp\' && p_super && '_All_CDS.txt'.

cl_gui_frontend_services=>gui_download(
  EXPORTING
    filename = lv_file
    filetype = 'ASC'
  CHANGING
    data_tab = lt_out ).

WRITE: / 'Exported', lines( lt_cds ), 'CDS views to', lv_file.
