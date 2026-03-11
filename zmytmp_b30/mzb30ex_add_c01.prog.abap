*&---------------------------------------------------------------------*
*& Include          MZB30EX_ADD_C01
*&---------------------------------------------------------------------*

CLASS lcl_event_handler DEFINITION.
  PUBLIC SECTION.
    CLASS-METHODS:
      on_double_click FOR EVENT double_click OF cl_gui_alv_grid IMPORTING es_row_no sender,
      on_user_command FOR EVENT user_command OF cl_gui_alv_grid IMPORTING e_ucomm,
      on_toolbar FOR EVENT toolbar OF cl_gui_alv_grid IMPORTING e_object,
      on_toolbar_book FOR EVENT toolbar OF cl_gui_alv_grid IMPORTING e_object,
      on_button_click FOR EVENT button_click OF cl_gui_alv_grid IMPORTING es_row_no es_col_id sender,
      on_hotspot_click FOR EVENT hotspot_click OF cl_gui_alv_grid IMPORTING es_row_no e_column_id,
      on_before_user_command FOR EVENT before_user_command OF cl_gui_alv_grid IMPORTING e_ucomm.

ENDCLASS.

CLASS lcl_event_handler IMPLEMENTATION.
  METHOD on_double_click.
    CASE sender.
      WHEN go_alv_flight_l.
        READ TABLE gt_sflight_l INTO gs_sflight_l INDEX es_row_no-row_id.

        SELECT *
          FROM ztsflight_cl204
          INTO CORRESPONDING FIELDS OF TABLE gt_sflight_r
          WHERE carrid = gs_sflight_l-carrid
            AND connid = gs_sflight_l-connid.

*        gs_layo_sflight-info_fname = 'COL_FLD'.
        DATA : lv_date TYPE s_date.

        LOOP AT gt_sflight_r INTO gs_sflight_r.
          " 점유율 계산
          gs_sflight_r-seatsremain = gs_sflight_r-seatsmax - gs_sflight_r-seatsocc.
          gs_sflight_r-seatsremain_b = gs_sflight_R-seatsmax_b - gs_sflight_r-seatsocc_b.
          gs_sflight_R-seatsremain_f = gs_sflight_r-seatsmax_f - gs_sflight_r-seatsocc_f.

          CALL FUNCTION 'Z_BC400_B30_COMP_PERCENTAGE'
            EXPORTING
              iv_act           = gs_sflight_r-seatsocc + gs_sflight_r-seatsocc_b + gs_sflight_r-seatsocc_f
              iv_max           = gs_sflight_r-seatsmax + gs_sflight_r-seatsmax_b + gs_sflight_r-seatsmax_f
            IMPORTING
              ev_percentage    = gs_sflight_r-rate
            EXCEPTIONS
              division_by_zero = 1
              OTHERS           = 2.
          IF sy-subrc <> 0.
            MESSAGE '0으로 나눌 수 없습니다.' TYPE 'E'.
          ENDIF.

          gs_sflight_r-rate_disp = |{ gs_sflight_r-rate }|.     "-를 앞으로 빼기 위해서

          " 임박한 날짜 빨간색 표시
          lv_date = gs_sflight_r-fldate - sy-datum.

          IF lv_date >= 1 AND lv_date < 14.
            gs_sflight_r-col_fld = 'C610'.
          ENDIF.

          " 남은 좌석 기준으로 신호등 표시
          DATA: lv_occ_sum TYPE i.
          lv_occ_sum = gs_sflight_r-seatsocc + gs_sflight_r-seatsocc_b + gs_sflight_r-seatsocc_f.
          IF lv_occ_sum <= 100.
            gs_sflight_r-excp_fld = '1'.
          ELSEIF lv_occ_sum >= 101 AND lv_occ_sum <= 300.
            gs_sflight_r-excp_fld = '2'.
          ELSE.
            gs_sflight_r-excp_fld = '3'.
          ENDIF.

          MODIFY gt_sflight_r FROM gs_sflight_r.
        ENDLOOP.

        IF sy-subrc = 0.
          PERFORM refresh_alv USING go_alv_flight_r.
        ENDIF.

      WHEN go_alv_flight_r.
        READ TABLE gt_sflight_r INTO gs_sflight_r INDEX es_row_no-row_id.
        gs_seatocc_total = gs_sflight_r-seatsocc + gs_sflight_r-seatsocc_b + gs_sflight_r-seatsocc_f.

        CALL SCREEN 310 STARTING AT 2 2 ENDING AT 50 10.

      WHEN OTHERS.
    ENDCASE.
  ENDMETHOD.

  METHOD on_toolbar.
    DATA ls_button TYPE stb_button.

    CLEAR ls_button.
    ls_button-function = 'EDIT'.
    ls_button-icon = icon_change.
    ls_button-quickinfo = 'Edit'.
    ls_button-butn_type = 0.
    ls_button-text = 'Edit'.
    INSERT ls_button INTO TABLE e_object->mt_toolbar.

    CLEAR ls_button.
    ls_button-function = 'SAVE'.
    ls_button-icon = icon_system_save.
    ls_button-quickinfo = 'Save'.
    ls_button-butn_type = 0.
    ls_button-text = 'Save'.
    INSERT ls_button INTO TABLE e_object->mt_toolbar.

    CLEAR ls_button.
    ls_button-function = 'DELETE'.
    ls_button-icon = icon_delete.
    ls_button-quickinfo = 'Delete'.
    ls_button-butn_type = 0.
    ls_button-text = 'Delete'.
    INSERT ls_button INTO TABLE e_object->mt_toolbar.

    CLEAR ls_button.
    ls_button-function = 'INSERT'.
    ls_button-icon = icon_create.
    ls_button-quickinfo = '고객정보 추가하기'.
    ls_button-butn_type = 0.
    ls_button-text = '고객정보 추가하기'.
    INSERT ls_button INTO TABLE e_object->mt_toolbar.
  ENDMETHOD.

  METHOD on_toolbar_book.
    DATA ls_button TYPE stb_button.
    ls_button-butn_type = 3.
    INSERT ls_button INTO TABLE e_object->mt_toolbar.

    CLEAR ls_button.
    ls_button-function = 'SAVE_BOOK'.
    ls_button-icon = icon_change.
    ls_button-quickinfo = 'SAVE'.
    ls_button-butn_type = 0.
    ls_button-text = 'SAVE'.
    INSERT ls_button INTO TABLE e_object->mt_toolbar.

  ENDMETHOD.

  METHOD on_user_command.
    DATA: lv_row TYPE i,
          lv_col TYPE i.

    CASE e_ucomm.
      WHEN 'EDIT'.
*        CALL METHOD go_alv_custom->get_current_cell
*          IMPORTING
*            e_row = lv_row.
*        MESSAGE 'Row : ' && lv_row TYPE 'I'.
        PERFORM set_edit_rows.
      WHEN 'SAVE'.
        PERFORM save_data.
      WHEN 'DELETE'.
        PERFORM delete_data.
      WHEN 'INSERT'.
        CALL SCREEN 420 STARTING AT 5 5.
      WHEN 'INFORMATION'.
        MESSAGE '해당 행을 더블클릭 해주세요!' TYPE 'I'.
      WHEN 'SAVE_BOOK'.
        PERFORM save_book_data.
    ENDCASE.
  ENDMETHOD.

  METHOD on_button_click.
    IF es_col_id-fieldname = 'RESERVE_HISTORY'.
      PERFORM get_sbook_data USING es_row_no-row_id.
      CALL SCREEN 410 STARTING AT 5 5.
    ENDIF.
  ENDMETHOD.

  METHOD on_hotspot_click.
    READ TABLE gt_book_data INTO gs_book_data INDEX es_row_no-row_id.

    SELECT SINGLE *
      FROM ztscustom_cl204
      INTO CORRESPONDING FIELDS OF qs_resv
      WHERE id = gs_book_data-customid.

    DATA: lv_printstr1 TYPE string,
          lv_printstr2 TYPE string.

    lv_printstr1 = icon_envelope_closed && '고객 이메일: ' && qs_resv-email.
    lv_printstr2 = icon_phone && '고객 번호: ' && qs_resv-telephone.

    CALL FUNCTION 'POPUP_TO_DISPLAY_TEXT'
      EXPORTING
        titel     = '알림'
        textline1 = lv_printstr1
        textline2 = lv_printstr2. " 자동으로 줄이 바뀌어 나옵니다.
  ENDMETHOD.

  METHOD on_before_user_command.
    CASE e_ucomm.
      WHEN go_alv_flight_l->mc_fc_detail.
        CALL METHOD go_alv_flight_l->set_user_command
          EXPORTING
            i_ucomm = 'INFORMATION'.
      WHEN OTHERS.
    ENDCASE.
  ENDMETHOD.
ENDCLASS.
