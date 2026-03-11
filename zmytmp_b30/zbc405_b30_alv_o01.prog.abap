*&---------------------------------------------------------------------*
*& Include          YPROGB30_0015_O01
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
*        parent                      =
        container_name              = 'AREA'
*        style                       =
*        lifetime                    = lifetime_default
*        repid                       =
*        dynnr                       =
*        no_autodef_progid_dynnr     =
      EXCEPTIONS
        cntl_error                  = 1
        cntl_system_error           = 2
        create_error                = 3
        lifetime_error              = 4
        lifetime_dynpro_dynpro_link = 5
        others                      = 6
        .
    IF sy-subrc <> 0.
      MESSAGE 'Container 생성 중 오류!' TYPE 'E'.
    ENDIF.

    CREATE OBJECT go_alv
      EXPORTING
*        i_shellstyle      = 0
*        i_lifetime        =
        i_parent          = go_cont
*        i_appl_events     = SPACE
*        i_parentdbg       =
*        i_applogparent    =
*        i_graphicsparent  =
*        i_name            =
*        i_fcat_complete   = SPACE
*        o_previous_sral_handler =
*        i_use_one_ux_appearance = ABAP_FALSE
*        o_common_hub      =
      EXCEPTIONS
        error_cntl_create = 1
        error_cntl_init   = 2
        error_cntl_link   = 3
        error_dp_create   = 4
        others            = 5
        .
    IF sy-subrc <> 0.
      MESSAGE 'ALV Grid 생성 중에 오류' TYPE 'E'.
    ENDIF.

    PERFORM set_layout.
    PERFORM set_fieldcat.

    SET HANDLER lcl_event_handler=>on_hotspot_click FOR go_alv.

    CALL METHOD go_alv->set_table_for_first_display
      EXPORTING
*        i_buffer_active               =
*        i_bypassing_buffer            =
*        i_consistency_check           =
*        i_structure_name              = 'SPFLI'
*        is_variant                    =
*        i_save                        =
*        i_default                     = 'X'
        is_layout                     = gs_layout
*        is_print                      =
*        it_special_groups             =
*        it_toolbar_excluding          =
*        it_hyperlink                  =
*        it_alv_graphics               =
*        it_except_qinfo               =
*        ir_salv_adapter               =
      CHANGING
        it_outtab                     = gt_data
        it_fieldcatalog               = gt_fcat
*        it_sort                       =
*        it_filter                     =
      EXCEPTIONS
        invalid_parameter_combination = 1
        program_error                 = 2
        too_many_lines                = 3
        others                        = 4
            .
    IF sy-subrc <> 0.
      MESSAGE 'Display 중에 오류' TYPE 'E'.
    ENDIF.

  ELSE.
    CALL METHOD go_alv->refresh_table_display
*      EXPORTING
*        is_stable      =
*        i_soft_refresh =
      EXCEPTIONS
        finished       = 1
        others         = 2
            .
    IF sy-subrc <> 0.
      MESSAGE 'Refresh 중에 오류' TYPE 'E'.
    ENDIF.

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
*& Module INIT_DIALOG_ALV OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE init_dialog_alv OUTPUT.
    IF go_cont2 IS INITIAL.
    CREATE OBJECT go_cont2
      EXPORTING
*        parent                      =
        container_name              = 'DIALOG_AREA'
*        style                       =
*        lifetime                    = lifetime_default
*        repid                       =
*        dynnr                       =
*        no_autodef_progid_dynnr     =
      EXCEPTIONS
        cntl_error                  = 1
        cntl_system_error           = 2
        create_error                = 3
        lifetime_error              = 4
        lifetime_dynpro_dynpro_link = 5
        others                      = 6
        .
    IF sy-subrc <> 0.
      MESSAGE 'Container 생성 중 오류!' TYPE 'E'.
    ENDIF.

    CREATE OBJECT go_alv2
      EXPORTING
*        i_shellstyle      = 0
*        i_lifetime        =
        i_parent          = go_cont2
*        i_appl_events     = SPACE
*        i_parentdbg       =
*        i_applogparent    =
*        i_graphicsparent  =
*        i_name            =
*        i_fcat_complete   = SPACE
*        o_previous_sral_handler =
*        i_use_one_ux_appearance = ABAP_FALSE
*        o_common_hub      =
      EXCEPTIONS
        error_cntl_create = 1
        error_cntl_init   = 2
        error_cntl_link   = 3
        error_dp_create   = 4
        others            = 5
        .
    IF sy-subrc <> 0.
      MESSAGE 'ALV Grid 생성 중에 오류' TYPE 'E'.
    ENDIF.

    PERFORM set_layout.
    SET HANDLER lcl_event_handler=>on_toolbar FOR go_alv2.
    SET HANDLER lcl_event_handler=>on_user_command FOR go_alv2.


    CALL METHOD go_alv2->set_table_for_first_display
      EXPORTING
*        i_buffer_active               =
*        i_bypassing_buffer            =
*        i_consistency_check           =
        i_structure_name              = 'SFLIGHT'
*        is_variant                    =
        i_save                        = 'A'
*        i_default                     = 'X'
        is_layout                     = gs_layout
*        is_print                      =
*        it_special_groups             =
*        it_toolbar_excluding          =
*        it_hyperlink                  =
*        it_alv_graphics               =
*        it_except_qinfo               =
*        ir_salv_adapter               =
      CHANGING
        it_outtab                     = gt_flight
*        it_fieldcatalog               = gt_fcat
*        it_sort                       =
*        it_filter                     =
      EXCEPTIONS
        invalid_parameter_combination = 1
        program_error                 = 2
        too_many_lines                = 3
        others                        = 4
            .
    IF sy-subrc <> 0.
      MESSAGE 'Display 중에 오류' TYPE 'E'.
    ENDIF.

  ELSE.
    CALL METHOD go_alv2->refresh_table_display
*      EXPORTING
*        is_stable      =
*        i_soft_refresh =
      EXCEPTIONS
        finished       = 1
        others         = 2
            .
    IF sy-subrc <> 0.
      MESSAGE 'Refresh 중에 오류' TYPE 'E'.
    ENDIF.

  ENDIF.
ENDMODULE.
