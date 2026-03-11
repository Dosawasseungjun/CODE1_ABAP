*&---------------------------------------------------------------------*
*& Include          ZPROGB30_0029_C01
*&---------------------------------------------------------------------*


" 클래스 정의부
CLASS lcl_event_handler DEFINITION.
  PUBLIC SECTION.
  CLASS-METHODS: ON_DOUBLE_CLICK FOR EVENT DOUBLE_CLICK OF cl_gui_alv_grid IMPORTING es_row_no e_column sender.
  " CL_GUI_ALV_GRID 클래스의 더블클릭 이벤트가 발생하면 ON_DOUBLE_CLICK이라는 메서드를 실행하겠다.

  CLASS-METHODS: ON_HOTSPOT_CLICK FOR EVENT hotspot_click OF cl_gui_alv_grid IMPORTING es_row_no e_column_id sender,
                 ON_TOOLBAR FOR EVENT toolbar OF cl_gui_alv_grid IMPORTING e_object, "툴바의 버튼 그자체에 대한 method
                 on_user_command FOR EVENT user_command OF cl_gui_alv_grid IMPORTING e_ucomm, "버튼 눌렀을 때 동작에 대한 method
                 on_button_click FOR EVENT button_click OF cl_gui_alv_grid IMPORTING es_row_no es_col_id, "row의 버튼 클릭했을 떄
                 on_before_user_command FOR EVENT before_user_command OF cl_gui_alv_grid IMPORTING e_ucomm.
ENDCLASS.

CLASS lcl_event_handler IMPLEMENTATION.
  METHOD ON_DOUBLE_CLICK.
    IF sender = go_alv.
      MESSAGE I004(ZMCB30) WITH ES_ROW_NO-row_id e_column-fieldname.
    ENDIF.
  ENDMETHOD.

  METHOD on_hotspot_click.
    IF sender = go_alv.
      MESSAGE I004(ZMCB30) WITH e_column_id-fieldname 'Hotspot'.
    ENDIF.
  ENDMETHOD.

  METHOD on_toolbar.
    DATA ls_button TYPE stb_button.
    ls_button-butn_type = 3. " 구분자 - 여기서부터 custom button 구현할게~ 라는 의미
    INSERT ls_button INTO TABLE e_object->mt_toolbar.

    CLEAR ls_button.
    ls_button-function = 'CUSTOM_TB'.
    ls_button-icon = ICON_FLIGHT.
    ls_button-quickinfo = 'This is tooltip~~'.
    ls_button-butn_type = 0.
    ls_button-text = 'flight'.
    INSERT ls_button INTO TABLE e_object->mt_toolbar.
  ENDMETHOD.

  METHOD on_user_command.
    DATA: lv_row TYPE I,
          lv_col TYPE I.
    CASE e_ucomm.
      WHEN 'CUSTOM_TB'.

        CALL METHOD go_alv->get_current_cell
          IMPORTING
            e_row     = lv_row
            e_col     = lv_col
            .

        MESSAGE `row: ` && lv_row && `, Column: ` && lv_col TYPE 'I'.
      WHEN 'NEW_DETAIL'.
        MESSAGE `새로운 detail locgic!` TYPE 'I'.
      WHEN OTHERS.
    ENDCASE.
  ENDMETHOD.

  METHOD on_button_click.
    CASE es_col_id-fieldname.
      WHEN 'DISPLAY_BOOKINGS'.
        READ TABLE gt_data INTO gs_data INDEX es_row_no-row_id.
        IF sy-subrc = 0.
          MESSAGE gs_data-class TYPE 'I'.
        ENDIF.
      WHEN OTHERS.
    ENDCASE.

  ENDMETHOD.

  METHOD on_before_user_command.
    CASE e_ucomm.
      WHEN go_alv->mc_fc_detail.
         CALL METHOD go_alv->set_user_command
           EXPORTING
             i_ucomm = 'NEW_DETAIL'.

      WHEN OTHERS.
    ENDCASE.
  ENDMETHOD.
ENDCLASS.
