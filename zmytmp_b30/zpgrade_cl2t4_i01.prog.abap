*&---------------------------------------------------------------------*
*& Include          ZPGRADE_CL2T4_I01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0100 INPUT.
  CASE ok_code.
    WHEN 'BACK'.
      LEAVE TO SCREEN 0.
    WHEN 'GRADING'.
      CALL SCREEN 110 STARTING AT 5 5.
    WHEN OTHERS.
  ENDCASE.
ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  EXIT  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exit INPUT.
  CASE ok_code.
    WHEN 'EXIT'.
      LEAVE PROGRAM.
    WHEN 'CANCEL'.
      LEAVE TO SCREEN 0.
    WHEN 'CANC'.
      LEAVE TO SCREEN 0.
    WHEN OTHERS.
  ENDCASE.
ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0110  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0110 INPUT.
  CASE ok_code.
    WHEN 'OK'.
      DATA: lt_select_data TYPE lvc_t_row,
            ls_select_data TYPE lvc_s_row,
            ls_class       LIKE gs_class_data.

      CALL METHOD go_alv_cls->get_selected_rows
        IMPORTING
          et_index_rows = lt_select_data.

      IF lt_select_data IS NOT INITIAL.
        LOOP AT lt_select_data INTO ls_select_data.
          READ TABLE gt_class_data INTO ls_class INDEX ls_select_data-index.
        ENDLOOP.
        IF sy-subrc = 0.
          SELECT
            a~user_id,
            b~user_name,
            c~crs_name,
            c~ssn_id,
            c~cls_name
            FROM ztuser_cl2t4 AS b RIGHT JOIN ztclasslog_cl2t4 AS a ON a~user_id = b~user_id
              LEFT JOIN zvclsinfo_cl2t4 AS c ON a~cls_id = c~cls_id
            INTO CORRESPONDING FIELDS OF TABLE @gt_grade_data2
            WHERE a~cls_id = @ls_class-cls_id
            ORDER BY a~user_id.

          LOOP AT gt_grade_data2 INTO gs_grade_data.
            MOVE-CORRESPONDING gs_test_dropdown TO gs_grade_data.
            DATA: ls_grade_data LIKE gs_grade_data.
            READ TABLE gt_grade_data INTO ls_grade_data WITH KEY user_id = gs_grade_data-user_id test_id = gs_grade_data-test_id.
            IF sy-subrc = 0.
              gs_grade_data-point = ls_grade_data-point.
            ENDIF.
            MODIFY gt_grade_data2 FROM gs_grade_data.
          ENDLOOP.
        ENDIF.
        PERFORM reset_filter.
        CALL SCREEN 120.
        LEAVE TO SCREEN 0.
      ELSE.
        MESSAGE i032(ZMC_CL2T4).
      ENDIF.
    WHEN 'SEARCH'.
      PERFORM set_filter.
    WHEN 'CHNG'.
      IF test_input IS NOT INITIAL.
        READ TABLE gt_test_data INTO gs_test_dropdown WITH KEY test_id = test_input.
      ENDIF.

    WHEN OTHERS.

  ENDCASE.
ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0120  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0120 INPUT.
  CASE ok_code.
    WHEN 'BACK'.
      LEAVE TO SCREEN 0.
    WHEN 'SAVE'.
      DATA: lv_valid TYPE c.
      CALL METHOD go_alv_gd->check_changed_data(
        IMPORTING
          e_valid = lv_valid
       ).

      IF lv_valid IS INITIAL.
        EXIT.
      ENDIF.
      DATA: lt_save_grade TYPE TABLE OF ztgrade_cl2t4,
            ls_save_grade TYPE ztgrade_cl2t4.

      " 1. DB 테이블 구조에 맞게 데이터 변환
      LOOP AT gt_grade_data2 INTO DATA(ls_ui).
        CLEAR ls_save_grade.
        ls_save_grade-mandt   = sy-mandt.
        ls_save_grade-user_id = ls_ui-user_id.
        ls_save_grade-test_id = ls_ui-test_id.
        ls_save_grade-point   = ls_ui-point.
        APPEND ls_save_grade TO lt_save_grade.
      ENDLOOP.

      " 2. DB 업데이트
      IF lt_save_grade IS NOT INITIAL.
        MODIFY ztgrade_cl2t4 FROM TABLE lt_save_grade.

        IF sy-subrc = 0.
          COMMIT WORK.
          MESSAGE s101(ZMC_CL2T4).

          " 3. 데이터 재조회 (전체 성적 리스트인 gt_grade_data 갱신)
          PERFORM refresh_grade_data.

          " 4. ALV 화면 새로고침 (필요 시)
          PERFORM refresh_alv USING go_alv.
        ELSE.
          ROLLBACK WORK.
          MESSAGE e107(ZMC_CL2T4).
        ENDIF.
      ENDIF.
    WHEN OTHERS.
  ENDCASE.
ENDMODULE.
