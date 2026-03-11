*&---------------------------------------------------------------------*
*& Include          YPROGB30_0016_C01
*&---------------------------------------------------------------------*

CLASS lcl_event_handler DEFINITION.
  PUBLIC SECTION.
    CLASS-METHODS:
      on_toolbar FOR EVENT toolbar OF cl_gui_alv_grid IMPORTING e_object,
      on_user_command FOR EVENT user_command OF cl_gui_alv_grid IMPORTING e_ucomm,
      on_double_click FOR EVENT double_click OF cl_gui_alv_grid IMPORTING sender es_row_no.
ENDCLASS.

CLASS lcl_event_handler IMPLEMENTATION.
  METHOD on_toolbar.
    DATA ls_button TYPE stb_button.
    ls_button-butn_type = 3.
    INSERT ls_button INTO TABLE e_object->mt_toolbar.

    CLEAR ls_button.
    ls_button-function = 'DELETE'.
    ls_button-icon = icon_delete.
    ls_button-quickinfo = 'Delete selected rows'.
    ls_button-butn_type = 0.
    ls_button-text = 'Delete'.
    INSERT ls_button INTO TABLE e_object->mt_toolbar.
  ENDMETHOD.

  METHOD on_user_command.
    CASE e_ucomm.
      WHEN 'DELETE'.
        DATA: lt_select_data TYPE lvc_t_row,
              ls_select_data TYPE lvc_s_row,
              ls_data LIKE gs_data,
              lt_data LIKE gt_data.

        CALL METHOD go_alv->get_selected_rows
          IMPORTING
            et_index_rows = lt_select_data
            .

        IF lt_select_data IS NOT INITIAL.
          LOOP AT lt_select_data INTO ls_select_data.
            READ TABLE gt_data INTO ls_data INDEX ls_select_data-index.
            IF sy-subrc = 0.
              DELETE FROM ztmycarrier_b30 WHERE carrid = ls_data-carrid AND connid = ls_data-connid.
            ENDIF.
          ENDLOOP.

          PERFORM get_data.
          PERFORM refresh_alv CHANGING go_alv.
          MESSAGE '데이터를 잘 삭제했어용~' TYPE 'I'.
        ELSE.
          MESSAGE '삭제할 데이터를 선택해주세용~' TYPE 'I'.
        ENDIF.
      WHEN OTHERS.
    ENDCASE.
  ENDMETHOD.

  METHOD on_double_click.
    IF sender = go_alv.
      DATA: lt_flight TYPE TABLE OF sflight,
            ls_data LIKE gs_data.

      READ TABLE gt_data INTO ls_data INDEX es_row_no-row_id.

      SELECT *
        FROM sflight
        INTO TABLE lt_flight
        WHERE carrid = ls_data-carrid AND connid = ls_data-connid.

      IF sy-subrc = 0.
        EXPORT crd FROM ls_data-carrid
               cod FROM ls_data-connid
               TO MEMORY ID 'CARCON'.

        SUBMIT ZREADSFLIGHT_B30 AND RETURN.

      ELSE.
        MESSAGE '데이터가 없거나 쿼리 중 문제가 발생했어요 ㅠ' TYPE 'I' DISPLAY LIKE 'E'.
      ENDIF.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
