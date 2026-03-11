*&---------------------------------------------------------------------*
*& Include          ZPGRADE_CL2T4_C01
*&---------------------------------------------------------------------*

CLASS lcl_event_handler DEFINITION.
  PUBLIC SECTION.
    CLASS-METHODS:
      on_toolbar FOR EVENT toolbar OF cl_gui_alv_grid IMPORTING e_object,
      on_user_command FOR EVENT user_command OF cl_gui_alv_grid IMPORTING e_ucomm,
      handle_data_changed FOR EVENT data_changed OF cl_gui_alv_grid IMPORTING er_data_changed.

ENDCLASS.

CLASS lcl_event_handler IMPLEMENTATION.
  METHOD on_toolbar.
    DATA: ls_button TYPE stb_button.
    ls_button-butn_type = 3.
    INSERT ls_button INTO TABLE e_object->mt_toolbar.

    CLEAR ls_button.
    ls_button-function = 'AVERAGE'.
    ls_button-icon = icon_abc.
    ls_button-quickinfo = 'get average'.
    ls_button-butn_type = 0.
    ls_button-text = '평균 구하기'.
    INSERT ls_button INTO TABLE e_object->mt_toolbar.
  ENDMETHOD.

  METHOD on_user_command.
    CASE e_ucomm.
      WHEN 'AVERAGE'.
        DATA: lt_select_data TYPE lvc_t_row,
              ls_select_data TYPE lvc_s_row.

        CALL METHOD go_alv->get_selected_rows
          IMPORTING
            et_index_rows = lt_select_data.

        IF lt_select_data IS NOT INITIAL.
          DATA: lv_avg TYPE p DECIMALS 2,
                lv_cnt TYPE i.
          LOOP AT lt_select_data INTO ls_select_data.
            READ TABLE gt_grade_data INTO gs_grade_data INDEX ls_select_data-index.
            lv_avg = lv_avg + gs_grade_data-point.
            lv_cnt = lv_cnt + 1.
          ENDLOOP.
          lv_avg = lv_avg / lv_cnt.
          MESSAGE '평균은' && lv_avg && `입니다.` TYPE 'I'.
        ELSE.
          MESSAGE i032(ZMC_CL2T4).
        ENDIF.
      WHEN OTHERS.
    ENDCASE.
  ENDMETHOD.

  METHOD handle_data_changed.
    DATA: ls_mod_cell TYPE lvc_s_modi.

    " 변경된 모든 셀을 루프 돌며 체크
    LOOP AT er_data_changed->mt_good_cells INTO ls_mod_cell.

      CASE ls_mod_cell-fieldname.
        WHEN 'POINT'. " 성적 필드 체크
          " 1. 입력된 값 가져오기
          IF ls_mod_cell-value > gs_test_dropdown-end_point OR ls_mod_cell-value < 0.
            " 2. 오류 메시지 등록 (셀에 빨간 테두리가 생김)
            CALL METHOD er_data_changed->add_protocol_entry
              EXPORTING
                i_msgid     = '00'
                i_msgno     = '001'
                i_msgty     = 'E'
                i_msgv1     = '올바른 점수를 입력해주세요.'
                i_fieldname = ls_mod_cell-fieldname
                i_row_id    = ls_mod_cell-row_id.
          ENDIF.
      ENDCASE.

    ENDLOOP.
  ENDMETHOD.
ENDCLASS.
