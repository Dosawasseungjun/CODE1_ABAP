*&---------------------------------------------------------------------*
*& Include          ZPATTEND_CL2T4_E01
*&---------------------------------------------------------------------*

INITIALIZATION.
  btn_text = '조회하기'.
  rst_text = '초기화'.

  so_fdt-sign = 'I'.
  so_fdt-option = 'BT'.
  so_fdt-low = sy-datum - 7.
  so_fdt-high = sy-datum.

  gs_filter-fieldname = 'ATTEND_DATE'.
  gs_filter-sign = so_fdt-sign.
  gs_filter-option = so_fdt-option.
  gs_filter-low = so_fdt-low.
  gs_filter-high = so_fdt-high.

  APPEND so_fdt.
  APPEND gs_filter TO gt_filter.
  CLEAR: so_fdt, gs_filter.

  GET PARAMETER ID 'ZACC_TYPE' FIELD user_acc.
  " user_acc = 'M'.



AT SELECTION-SCREEN ON BLOCK blk1.


AT SELECTION-SCREEN OUTPUT. " PBO
  "실행버튼 없애기
  DATA: lt_exclude TYPE TABLE OF sy-ucomm.

  " 실행 버튼(F8)의 기능 코드는 보통 'ONLI'입니다.
  APPEND 'ONLI' TO lt_exclude.

  CALL FUNCTION 'RS_SET_SELSCREEN_STATUS'
    EXPORTING
      p_status  = sy-pfkey      " 현재 화면의 Status 유지
      p_program = sy-repid      " 현재 프로그램 리포트
    TABLES
      p_exclude = lt_exclude.   " 제외할 버튼 리스트 전달

  PERFORM get_attend_data.

  IF go_docking IS INITIAL.
    CREATE OBJECT go_docking
      EXPORTING
        side      = cl_gui_docking_container=>dock_at_right
        extension = 600
        repid     = sy-repid
        dynnr     = sy-dynnr.

    CREATE OBJECT go_alv EXPORTING i_parent = go_docking.

    PERFORM set_layout.
    PERFORM set_sorter.
    PERFORM set_fieldcat.

    SET HANDLER lcl_event_handler=>on_toolbar FOR go_alv.
    SET HANDLER lcl_event_handler=>on_user_command FOR go_alv.
    SET HANDLER lcl_event_handler=>handle_data_changed FOR go_alv.

    " 중요: 값이 바뀌자마자 이벤트를 태우는 설정
    CALL METHOD go_alv->register_edit_event
      EXPORTING
        i_event_id = cl_gui_alv_grid=>mc_evt_modified. " 셀을 벗어날 때 즉시 발생

    CALL METHOD go_alv->set_table_for_first_display
      EXPORTING
*       i_structure_name              = 'ZTATTEND_CL2T4'
        is_layout                     = gs_layout
      CHANGING
        it_outtab                     = gt_att_data
        it_fieldcatalog               = gt_fcat
        it_sort                       = gt_sorter
        it_filter                     = gt_filter
      EXCEPTIONS
        invalid_parameter_combination = 1
        program_error                 = 2
        too_many_lines                = 3
        OTHERS                        = 4.
    IF sy-subrc <> 0.
      MESSAGE e002(zmc_cl2t4).
    ELSE.
      PERFORM set_drop_down.
    ENDIF.
  ELSE.
    PERFORM refresh_alv USING go_alv.
    PERFORM set_drop_down.
  ENDIF.


AT SELECTION-SCREEN. "PAI
  CASE sscrfields-ucomm.
    WHEN 'SEARCH'.
      PERFORM set_filter.
      MESSAGE s036(zmc_cl2t4).
    WHEN 'RESET'.
      PERFORM reset_filter.
      MESSAGE s018(zmc_cl2t4).
    WHEN OTHERS.
  ENDCASE.
