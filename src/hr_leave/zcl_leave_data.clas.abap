CLASS zcl_leave_data DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zcl_leave_data IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
    MODIFY zemp_leave_req FROM TABLE @( VALUE #(
      ( leave_id = 'LV0001' emp_id = 'E001' leave_type = 'CL'
        start_date = '20270105' end_date = '20270106' status = 'N' )
      ( leave_id = 'LV0002' emp_id = 'E002' leave_type = 'SL'
        start_date = '20270111' end_date = '20270111' status = 'A' )
      ( leave_id = 'LV0003' emp_id = 'E003' leave_type = 'EL'
        start_date = '20270118' end_date = '20270122' status = 'R' ) ) ).
    out->write( 'Leave test data loaded' ).
  ENDMETHOD.
ENDCLASS.

