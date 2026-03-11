*&---------------------------------------------------------------------*
*& Include          ZPATTEND_CL2T4_C01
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
    ls_button-function = 'SUBSIDY'.
    ls_button-icon = icon_money.
    ls_button-quickinfo = 'get subsidy'.
    ls_button-butn_type = 0.
    ls_button-text = '지원금 확인'.
    INSERT ls_button INTO TABLE e_object->mt_toolbar.

    IF gv_edit_mode = 'X'. " 저장
      CLEAR ls_button.
      ls_button-function = 'SAVE'.
      ls_button-icon = icon_system_save.
      ls_button-quickinfo = 'save modification'.
      ls_button-butn_type = 0.
      ls_button-text = '저장하기'.
      INSERT ls_button INTO TABLE e_object->mt_toolbar.
    ELSE.
      CLEAR ls_button.
      ls_button-function = 'EDIT'.
      ls_button-icon = icon_edit_file.
      ls_button-quickinfo = 'edit attendance status'.
      ls_button-butn_type = 0.
      ls_button-text = '수정하기'.
      INSERT ls_button INTO TABLE e_object->mt_toolbar.
    ENDIF.

  ENDMETHOD.

  METHOD on_user_command.
    CASE e_ucomm.
      WHEN 'SUBSIDY'.
        DATA: lt_select_data TYPE lvc_t_row,
              ls_select_data TYPE lvc_s_row.

        CALL METHOD go_alv->get_selected_rows
          IMPORTING
            et_index_rows = lt_select_data.

        IF lt_select_data IS NOT INITIAL.
          CLEAR gs_selected.
          LOOP AT lt_select_data INTO ls_select_data.
            READ TABLE gt_att_data INTO gs_selected INDEX ls_select_data-index.
            IF sy-subrc <> 0.
              MESSAGE e020(zmc_cl2t4).
            ENDIF.
          ENDLOOP.
          PERFORM get_round_data.
          PERFORM get_subsidy_table.
          CALL SCREEN 100 STARTING AT 50 1.
        ELSE.
          MESSAGE i032(ZMC_CL2T4).
        ENDIF.
      WHEN 'EDIT'.
        IF user_acc = 'M' OR user_acc = 'A'.
          gv_edit_mode = 'X'.
         PERFORM set_edit_row.
         PERFORM refresh_alv USING go_alv.
        ELSE.
          MESSAGE i041(ZMC_CL2T4).
        ENDIF.

      WHEN 'SAVE'.
        go_alv->check_changed_data( ).
        PERFORM save_data.
      WHEN OTHERS.
    ENDCASE.
  ENDMETHOD.

  METHOD handle_data_changed.
    DATA: ls_mod_cell TYPE lvc_s_modi.
    LOOP AT er_data_changed->mt_good_cells INTO ls_mod_cell.
      CASE ls_mod_cell-fieldname.
        WHEN 'ATTEND_STAT_TXT'.
          " 1. 선택된 값 가져오기 (예: 'A: 출석')
          DATA(lv_value) = ls_mod_cell-value.

          " 2. 코드 부분만 추출 (앞의 2글자만 가져오기)
          " 분리 기호(:)가 있다면 그 앞까지만 자르는 방식이 안전합니다.
          SPLIT lv_value AT ':' INTO DATA(lv_code) DATA(lv_text).
          lv_code = COND #( WHEN lv_code IS INITIAL THEN lv_value ELSE lv_code ).
          CONDENSE lv_code. " 공백 제거

          " 3. ALV의 변경된 값을 코드값으로 갱신
          CALL METHOD er_data_changed->modify_cell
            EXPORTING
              i_row_id    = ls_mod_cell-row_id
              i_fieldname = ls_mod_cell-fieldname
              i_value     = lv_value.
          READ TABLE gt_att_data INTO gs_att_data INDEX ls_mod_cell-row_id.
          gs_att_data-attend_status = lv_code.
          gs_att_data-attend_stat_txt = lv_value.

          CLEAR: gs_cell_style, gs_att_data-it_cell_style.

          MODIFY gt_att_data FROM gs_att_data INDEX ls_mod_cell-row_id.

          DATA: ls_mod_att TYPE ztattend_cl2t4.
          MOVE-CORRESPONDING gs_att_data TO ls_mod_att.
          ls_mod_att-mandt = sy-mandt.
          MODIFY ztattend_cl2t4 FROM ls_mod_att.

          PERFORM refresh_alv USING go_alv.
        WHEN OTHERS.
      ENDCASE.
    ENDLOOP.
  ENDMETHOD.
ENDCLASS.
