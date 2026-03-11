*&---------------------------------------------------------------------*
*& Include          ZABAPEXAM2_B30_I01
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
    WHEN 'MENU'.
      DATA: lt_select_data TYPE lvc_t_row,
            ls_select_data TYPE lvc_s_row.
      CALL METHOD go_alv->get_selected_rows
        IMPORTING
          et_index_rows = lt_select_data.

      IF lt_select_data IS INITIAL.
        MESSAGE '신청 가능한 항공편 예약을 선택하세요' TYPE 'I'.
      ELSE.
        READ TABLE lt_select_data INTO ls_select_data INDEX 1.
        READ TABLE gt_data INTO gs_now_screen INDEX ls_select_data-index.
        DATA: lv_carrname TYPE scarr-carrname,
              lv_name     TYPE scustom-name.

        IF gs_now_screen-status = 'B'.
          MESSAGE '이미 기내식 신청이 완료된 예약입니다. 변경을 원하시면 취소를 먼저 진행하세요.' TYPE 'I'.
        ELSE.
          gs_screen_data = gs_now_screen.
          SELECT SINGLE carrname FROM scarr INTO lv_carrname WHERE carrid = gs_now_screen-carrid.
          SELECT SINGLE name FROM scustom INTO lv_name WHERE id = gs_now_screen-customid.
          gs_screen_data-reqdate = sy-datum.
          input01 = lv_carrname.
          input02 = lv_name.
          CALL SCREEN 200.
        ENDIF.
      ENDIF.
    WHEN 'CANC'.
      DATA: lt_select_data3 TYPE lvc_t_row,
            ls_select_data3 TYPE lvc_s_row.
      CALL METHOD go_alv->get_selected_rows
        IMPORTING
          et_index_rows = lt_select_data3.

      IF lt_select_data3 IS INITIAL.
        MESSAGE '취소 가능한 기내식 신청 예약 건을 선택하세요' TYPE 'I'.
      ELSE.
        DATA: lv_flag2 TYPE i,
              lt_data  LIKE gt_data,
              ls_data  LIKE gs_data.

        LOOP AT lt_select_data3 INTO ls_select_data3.
          READ TABLE gt_data INTO gs_data INDEX ls_select_data3-index.
          IF gs_data-status <> 'B' OR gs_data-reqdate <> sy-datum.
            lv_flag2 = 1.
          ENDIF.
          APPEND gs_data TO lt_data.
        ENDLOOP.

        IF lv_flag2 = 1.
          MESSAGE '기내식 신청 취소가 불가능한 예약이 포함되어 있습니다' TYPE 'I'.
        ELSE.

          LOOP AT lt_data INTO ls_data.
            READ TABLE gt_menu INTO gs_menu WITH KEY carrid = ls_data-carrid
                                                     connid = ls_data-connid
                                                     fldate = ls_data-fldate
                                                     bookid = ls_data-bookid
                                                     reqdate = ls_data-reqdate.
            gs_menu-status = 'C'.
            gs_menu-enddate = sy-datum.
            MODIFY ztmenu_b30 FROM gs_menu.
          ENDLOOP.
          MESSAGE '취소가 완료되었습니다.' TYPE 'I'.
        ENDIF.

        PERFORM get_menu_data.
        PERFORM refresh_alv USING go_alv.

      ENDIF.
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
    WHEN OTHERS.
  ENDCASE.
ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0200  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0200 INPUT.
  CASE ok_code.
    WHEN 'BACK'.
      LEAVE TO SCREEN 0.
    WHEN 'SIGN'.
      IF gs_screen_data-status = 'B'.
        MESSAGE '이미 완료된 건입니다.' TYPE 'I'.
      ELSE.
        DATA: lt_select_data2 TYPE lvc_t_row,
              ls_select_data2 TYPE lvc_s_row.
        CALL METHOD go_alv_doc->get_selected_rows
          IMPORTING
            et_index_rows = lt_select_data2.

        IF lt_select_data2 IS INITIAL.
          MESSAGE '신청할 기내식을 선택해주세요' TYPE 'I'.
        ELSE.
          READ TABLE lt_select_data2 INTO ls_select_data2 INDEX 1.
          READ TABLE gt_menu_alv INTO gs_menu_alv INDEX ls_select_data2-index.

          DATA: lv_insert TYPE ztmenu_b30.
          MOVE-CORRESPONDING gs_screen_data TO lv_insert.
          MOVE-CORRESPONDING gs_menu_alv TO lv_insert.
          lv_insert-status  = 'B'.

          SELECT *
            FROM ztmenu_b30
            INTO TABLE gt_menu
            WHERE carrid = gs_screen_data-carrid AND
                  connid = gs_screen_data-connid AND
                  fldate = gs_screen_data-fldate AND
                  bookid = gs_screen_data-bookid.

          DATA: lv_flag TYPE i.

          IF sy-subrc = 0.
            LOOP AT gt_menu INTO gs_menu.
              DATA : lv_update TYPE ztmenu_b30.
              lv_update = gs_menu.
              IF gs_menu-status = 'B'.
                gs_menu-status = 'C'.
                gs_menu-enddate = sy-datum.
              ELSEIF gs_menu-status = 'C' AND gs_menu-reqdate = sy-datum.
                gs_menu-status = 'B'.
                gs_menu-enddate = '99991231'.
                lv_flag = 1.
              ENDIF.
              MODIFY ztmenu_b30 FROM gs_menu.
            ENDLOOP.
          ENDIF.

          IF lv_flag = 0.
            INSERT ztmenu_b30 FROM lv_insert.
          ENDIF.
        ENDIF.

        gs_screen_data-status = 'B'.
        PERFORM get_menu_data.
        PERFORM refresh_alv USING go_alv.
        MESSAGE '기내식 신청이 완료되었습니다.' TYPE 'I'.
      ENDIF.
    WHEN OTHERS.
  ENDCASE.
ENDMODULE.
