CLASS zcl_po_header_text DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_sadl_exit_calc_element_read.
ENDCLASS.

CLASS zcl_po_header_text IMPLEMENTATION.

  METHOD if_sadl_exit_calc_element_read~get_calculation_info.

    IF line_exists( it_requested_calc_elements[ table_line = 'HEADERNOTE' ] ).
      APPEND 'PURCHASEORDER' TO et_requested_orig_elements.
    ENDIF.
  ENDMETHOD.

  METHOD if_sadl_exit_calc_element_read~calculate.
    DATA: lt_data  TYPE STANDARD TABLE OF zc_poheadertext WITH DEFAULT KEY,
          lt_lines TYPE STANDARD TABLE OF tline,
          lv_name  TYPE tdobname.

    lt_data = CORRESPONDING #( it_original_data ).

    LOOP AT lt_data ASSIGNING FIELD-SYMBOL(<fs_row>).
      CLEAR: lt_lines, lv_name.
      lv_name = <fs_row>-PurchaseOrder.

      CALL FUNCTION 'READ_TEXT'
        EXPORTING
          id                      = 'F01'      " Standard PO Header Text ID
          language                = sy-langu
          name                    = lv_name
          object                  = 'EKKO'     " PO Header Text Object
        TABLES
          lines                   = lt_lines
        EXCEPTIONS
          id                      = 1
          language                = 2
          name                    = 3
          not_found               = 4
          object                  = 5
          reference_check         = 6
          wrong_access_to_archive = 7
          OTHERS                  = 8.

      IF sy-subrc = 0 AND lt_lines IS NOT INITIAL.
        <fs_row>-HeaderNote = lt_lines[ 1 ]-tdline.
      ELSE.
        <fs_row>-HeaderNote = 'No Header Note'.
      ENDIF.
    ENDLOOP.

    ct_calculated_data = CORRESPONDING #( lt_data ).
  ENDMETHOD.

ENDCLASS.

