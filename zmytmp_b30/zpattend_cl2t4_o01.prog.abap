*&---------------------------------------------------------------------*
*& Include          ZPATTEND_CL2T4_O01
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

  IF go_cont_rd IS INITIAL.
    CREATE OBJECT go_cont_rd
      EXPORTING
        container_name              = 'ROUND_AREA'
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
    CREATE OBJECT go_alv_rd
      EXPORTING
        i_parent          = go_cont_rd
      EXCEPTIONS
        error_cntl_create = 1
        error_cntl_init   = 2
        error_cntl_link   = 3
        error_dp_create   = 4
        OTHERS            = 5.
    IF sy-subrc <> 0.
      MESSAGE e001(ZMC_CL2T4).
    ENDIF.

    PERFORM set_layout_rd.
    PERFORM set_fieldcat_rd.

    CALL METHOD go_alv_rd->set_table_for_first_display
      EXPORTING
*       i_buffer_active               =
*       i_bypassing_buffer            =
*       i_consistency_check           =
*        i_structure_name              = 'ZTSUBSINFO_CL2T4'
*       is_variant                    = gs_variant
*       i_save                        = 'A' "A, X, U, ''
*       i_default                     = 'X'
        is_layout                     = gs_layout_rd
*       is_print                      =
*       it_special_groups             =
*       it_toolbar_excluding          = gt_uifunc
*       it_hyperlink                  =
*       it_alv_graphics               =
*       it_except_qinfo               =
*       ir_salv_adapter               =
      CHANGING
        it_outtab                     = gt_round_data
*       it_sort                       = gt_sorter
*       it_filter                     = gt_filter
        it_fieldcatalog               = gt_fcat_rd
      EXCEPTIONS
        invalid_parameter_combination = 1
        program_error                 = 2
        too_many_lines                = 3
        OTHERS                        = 4.
    IF sy-subrc <> 0.
      MESSAGE e002(ZMC_CL2T4).
    ENDIF.
  ELSE.
    PERFORM refresh_alv USING go_alv_rd.
  ENDIF.
ENDMODULE.
