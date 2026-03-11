*&---------------------------------------------------------------------*
*& Include          ZPGRADE_CL2T4_O01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Module STATUS_0100 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE status_0100 OUTPUT.
  SET PF-STATUS 'S100'.
  SET TITLEBAR 'T100'.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module INIT_ALV OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE init_alv OUTPUT.
  IF go_cont IS INITIAL.
    CREATE OBJECT go_cont
      EXPORTING
        container_name              = 'GRADE_AREA'
      EXCEPTIONS
        cntl_error                  = 1
        cntl_system_error           = 2
        create_error                = 3
        lifetime_error              = 4
        lifetime_dynpro_dynpro_link = 5
        OTHERS                      = 6.
    IF sy-subrc <> 0.
      MESSAGE e000(ZMC_CL2T4).
    ENDIF.

    " 3. ALV Grid 객체 생성
    CREATE OBJECT go_alv
      EXPORTING
        i_parent          = go_cont
      EXCEPTIONS
        error_cntl_create = 1
        error_cntl_init   = 2
        error_cntl_link   = 3
        error_dp_create   = 4
        OTHERS            = 5.
    IF sy-subrc <> 0.
      MESSAGE e001(ZMC_CL2T4).
    ENDIF.

    PERFORM set_layout.
    PERFORM set_sorter.
    PERFORM set_fieldcat.

    SET HANDLER lcl_event_handler=>on_toolbar FOR go_alv.
    SET HANDLER lcl_event_handler=>on_user_command FOR go_alv.

    " 4. ALV Grid 안에 method 사용해서 data display
    CALL METHOD go_alv->set_table_for_first_display
      EXPORTING
        is_layout                     = gs_layout
      CHANGING
        it_outtab                     = gt_grade_data
        it_sort                       = gt_sorter
        it_filter                     = gt_filter_gd
        it_fieldcatalog               = gt_fcat
      EXCEPTIONS
        invalid_parameter_combination = 1
        program_error                 = 2
        too_many_lines                = 3
        OTHERS                        = 4.
    IF sy-subrc <> 0.
      MESSAGE e002(ZMC_CL2T4).
    ENDIF.

    PERFORM set_filter_gd.
    PERFORM refresh_alv USING go_alv.
  ELSE.
    PERFORM refresh_alv USING go_alv.

  ENDIF.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module STATUS_0110 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE status_0110 OUTPUT.
 SET PF-STATUS 'S110'.
 SET TITLEBAR 'T110'.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module INIT_CLASS_ALV OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE init_class_alv OUTPUT.
  IF go_cont_cls IS INITIAL.
    CREATE OBJECT go_cont_cls
      EXPORTING
        container_name              = 'CLS_AREA'
      EXCEPTIONS
        cntl_error                  = 1
        cntl_system_error           = 2
        create_error                = 3
        lifetime_error              = 4
        lifetime_dynpro_dynpro_link = 5
        OTHERS                      = 6.
    IF sy-subrc <> 0.
      MESSAGE e000(ZMC_CL2T4).
    ENDIF.

    " 3. ALV Grid 객체 생성
    CREATE OBJECT go_alv_cls
      EXPORTING
        i_parent          = go_cont_cls
      EXCEPTIONS
        error_cntl_create = 1
        error_cntl_init   = 2
        error_cntl_link   = 3
        error_dp_create   = 4
        OTHERS            = 5.
    IF sy-subrc <> 0.
      MESSAGE e001(ZMC_CL2T4).
    ENDIF.

    PERFORM set_layout_cls.
    PERFORM set_fieldcat_cls.

    " 4. ALV Grid 안에 method 사용해서 data display
    CALL METHOD go_alv_cls->set_table_for_first_display
      EXPORTING
        is_layout                     = gs_layout_cls
      CHANGING
        it_outtab                     = gt_class_data
*        it_sort                       = gt_sorter
        it_filter                     = gt_filter
        it_fieldcatalog               = gt_fcat_cls
      EXCEPTIONS
        invalid_parameter_combination = 1
        program_error                 = 2
        too_many_lines                = 3
        OTHERS                        = 4.
    IF sy-subrc <> 0.
      MESSAGE e002(ZMC_CL2T4).
    ENDIF.

  ELSE.
    PERFORM refresh_alv USING go_alv_cls.

  ENDIF.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module SET_DROPDOWN_VALUES OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE set_dropdown_values OUTPUT.
  TYPE-POOLS: vrm.
  DATA: id TYPE vrm_id,
        values TYPE vrm_values,
        value LIKE LINE OF values.
  CLEAR values.
  LOOP AT gt_test_data INTO gs_test_data.
    value-key = gs_test_data-test_id.
    value-text = |{ gs_test_data-test_name } (시험일 : { gs_test_data-test_date })|.
    APPEND value TO values.
  ENDLOOP.

  id = 'TEST_INPUT'.

  CALL FUNCTION 'VRM_SET_VALUES'
    EXPORTING
      id                    = id
      values                = values
   EXCEPTIONS
     ID_ILLEGAL_NAME       = 1
     OTHERS                = 2
            .
  IF sy-subrc <> 0.
    MESSAGE e037(ZMC_CL2T4).
  ENDIF.

ENDMODULE.
*&---------------------------------------------------------------------*
*& Module STATUS_0120 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE status_0120 OUTPUT.
 SET PF-STATUS 'S120'.
 SET TITLEBAR 'T120'.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module INIT_GRADING_ALV OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE init_grading_alv OUTPUT.
  IF go_cont_gd IS INITIAL.
    CREATE OBJECT go_cont_gd
      EXPORTING
        container_name              = 'GRADING_AREA'
      EXCEPTIONS
        cntl_error                  = 1
        cntl_system_error           = 2
        create_error                = 3
        lifetime_error              = 4
        lifetime_dynpro_dynpro_link = 5
        OTHERS                      = 6.
    IF sy-subrc <> 0.
      MESSAGE e000(ZMC_CL2T4).
    ENDIF.

    " 3. ALV Grid 객체 생성
    CREATE OBJECT go_alv_gd
      EXPORTING
        i_parent          = go_cont_gd
      EXCEPTIONS
        error_cntl_create = 1
        error_cntl_init   = 2
        error_cntl_link   = 3
        error_dp_create   = 4
        OTHERS            = 5.
    IF sy-subrc <> 0.
      MESSAGE e001(ZMC_CL2T4).
    ENDIF.

    PERFORM set_layout_gd.
    PERFORM set_fieldcat_gd.

    SET HANDLER lcl_event_handler=>handle_data_changed FOR go_alv_gd.
    CALL METHOD go_alv_gd->set_table_for_first_display
      EXPORTING
        is_layout                     = gs_layout_gd
      CHANGING
        it_outtab                     = gt_grade_data2
*        it_sort                       = gt_sorter
*        it_filter                     = gt_filter
        it_fieldcatalog               = gt_fcat_gd
      EXCEPTIONS
        invalid_parameter_combination = 1
        program_error                 = 2
        too_many_lines                = 3
        OTHERS                        = 4.
    IF sy-subrc <> 0.
      MESSAGE e002(ZMC_CL2T4).
    ENDIF.

  ELSE.
    PERFORM refresh_alv USING go_alv_gd.

  ENDIF.
ENDMODULE.
