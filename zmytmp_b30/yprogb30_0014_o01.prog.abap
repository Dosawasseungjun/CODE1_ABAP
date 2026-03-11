*&---------------------------------------------------------------------*
*& Include          YPROGB30_0013_O01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Module STATUS_0100 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE status_0100 OUTPUT.
 SET PF-STATUS 'S100'.
 SET TITLEBAR 'T100' WITH sy-datum.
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
        container_name              = 'AREA'
      EXCEPTIONS
        cntl_error                  = 1
        cntl_system_error           = 2
        create_error                = 3
        lifetime_error              = 4
        lifetime_dynpro_dynpro_link = 5
        OTHERS                      = 6.
    IF sy-subrc <> 0.
      MESSAGE 'Container 생성 중 오류!' TYPE 'E'.
    ENDIF.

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
      MESSAGE 'ALV Grid 생성 중에 오류' TYPE 'E'.
    ENDIF.

    PERFORM set_layout.
    PERFORM set_sorter.
    PERFORM set_fieldcat.

    SET HANDLER lcl_event_handler=>on_double_click FOR go_alv.
    SET HANDLER lcl_event_handler=>on_hotspot_click FOR go_alv.
    CALL METHOD go_alv->set_table_for_first_display
      EXPORTING
*        i_buffer_active               =
*        i_bypassing_buffer            =
*        i_consistency_check           =
        i_structure_name              = 'ZSCARRFLIGHT_B30'
*        is_variant                    = gs_variant
*        i_save                        = 'A' "A, X, U, ''
*        i_default                     = 'X'
        is_layout                     = gs_layout
*        is_print                      =
*        it_special_groups             =
*        it_toolbar_excluding          = gt_uifunc
*        it_hyperlink                  =
*        it_alv_graphics               =
*        it_except_qinfo               =
*        ir_salv_adapter               =
      CHANGING
        it_outtab                     = gt_data
        it_sort                       = gt_sorter
*        it_filter                     = gt_filter
        it_fieldcatalog               = gt_fcat
      EXCEPTIONS
        invalid_parameter_combination = 1
        program_error                 = 2
        too_many_lines                = 3
        OTHERS                        = 4.
    IF sy-subrc <> 0.
      MESSAGE 'Display 중에 오류' TYPE 'E'.
    ENDIF.

  ELSE.
    CALL METHOD go_alv->refresh_table_display
      EXPORTING
*        is_stable      = gs_stable
        i_soft_refresh = '' " X : 정렬, 필터, 그외 기능들 유지
                             " _(빈값) : 전체 리프레쉬
      EXCEPTIONS
        finished       = 1
        OTHERS         = 2.
    IF sy-subrc <> 0.
      MESSAGE 'Refresh 중에 오류' TYPE 'E'.
    ENDIF.
  ENDIF.
ENDMODULE.
