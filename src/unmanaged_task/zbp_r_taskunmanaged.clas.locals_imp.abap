CLASS lhc_Task DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PUBLIC SECTION.
    CLASS-DATA: mt_create TYPE STANDARD TABLE OF ztask_unmgd WITH DEFAULT KEY,
                mt_update TYPE STANDARD TABLE OF ztask_unmgd WITH DEFAULT KEY,
                mt_delete TYPE STANDARD TABLE OF ztask_unmgd WITH DEFAULT KEY.

  PRIVATE SECTION.
    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR Task RESULT result.

    METHODS create FOR MODIFY
      IMPORTING entities FOR CREATE Task.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE Task.

    METHODS delete FOR MODIFY
      IMPORTING keys FOR DELETE Task.

    METHODS read FOR READ
      IMPORTING keys FOR READ Task RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK Task.
ENDCLASS.

CLASS lhc_Task IMPLEMENTATION.
  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD create.
    LOOP AT entities INTO DATA(ls_ent).
      APPEND VALUE #( task_id = ls_ent-TaskId
                      title   = ls_ent-Title
                      status  = COND #( WHEN ls_ent-Status IS INITIAL THEN 'OPEN' ELSE ls_ent-Status ) )
             TO mt_create.
    ENDLOOP.
  ENDMETHOD.

  METHOD update.
    LOOP AT entities INTO DATA(ls_ent).
      SELECT SINGLE * FROM ztask_unmgd WHERE task_id = @ls_ent-TaskId INTO @DATA(ls_db).
      IF ls_ent-%control-Title  = if_abap_behv=>mk-on. ls_db-title  = ls_ent-Title.  ENDIF.
      IF ls_ent-%control-Status = if_abap_behv=>mk-on. ls_db-status = ls_ent-Status. ENDIF.
      APPEND ls_db TO mt_update.
    ENDLOOP.
  ENDMETHOD.

  METHOD delete.
    LOOP AT keys INTO DATA(ls_key).
      APPEND VALUE #( task_id = ls_key-TaskId ) TO mt_delete.
    ENDLOOP.
  ENDMETHOD.

  METHOD read.
    SELECT * FROM ztask_unmgd
      FOR ALL ENTRIES IN @keys
      WHERE task_id = @keys-TaskId
      INTO CORRESPONDING FIELDS OF TABLE @result.
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.
ENDCLASS.

CLASS lsc_ZR_TASKUNMANAGED DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.
    METHODS finalize REDEFINITION.
    METHODS check_before_save REDEFINITION.
    METHODS save REDEFINITION.
    METHODS cleanup REDEFINITION.
    METHODS cleanup_finalize REDEFINITION.
ENDCLASS.

CLASS lsc_ZR_TASKUNMANAGED IMPLEMENTATION.
  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.
    IF lhc_task=>mt_create IS NOT INITIAL.
      INSERT ztask_unmgd FROM TABLE @lhc_task=>mt_create.
    ENDIF.
    IF lhc_task=>mt_update IS NOT INITIAL.
      MODIFY ztask_unmgd FROM TABLE @lhc_task=>mt_update.
    ENDIF.
    IF lhc_task=>mt_delete IS NOT INITIAL.
      DELETE ztask_unmgd FROM TABLE @lhc_task=>mt_delete.
    ENDIF.
    CLEAR: lhc_task=>mt_create, lhc_task=>mt_update, lhc_task=>mt_delete.
  ENDMETHOD.

  METHOD cleanup.
    CLEAR: lhc_task=>mt_create, lhc_task=>mt_update, lhc_task=>mt_delete.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.
ENDCLASS.
