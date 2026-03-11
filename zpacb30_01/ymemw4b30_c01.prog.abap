*&---------------------------------------------------------------------*
*& Include          YMEMW4B30_C01
*&---------------------------------------------------------------------*

CLASS lcl_event_handler DEFINITION.
  PUBLIC SECTION.
    CLASS-METHODS:
      on_hotspot_click FOR EVENT hotspot_click OF cl_gui_alv_grid IMPORTING e_row_id sender e_column_id,
      on_toolbar FOR EVENT toolbar OF cl_gui_alv_grid IMPORTING e_object,
      on_user_command FOR EVENT user_command OF cl_gui_alv_grid IMPORTING e_ucomm.
ENDCLASS.

CLASS lcl_event_handler IMPLEMENTATION.
  METHOD on_hotspot_click.
    CASE e_column_id-fieldname.
      WHEN 'NUM'.
        READ TABLE gt_num INTO gs_num INDEX e_row_id.

        DATA: str_res TYPE string VALUE `소인수분해 결과 : `.

        DATA: divisor TYPE I VALUE 1,
              s_divisor TYPE string.

        WHILE divisor <= gs_num-num.
          IF gs_num-num MOD divisor = 0.
            s_divisor = divisor.
            CONCATENATE str_res s_divisor ', ' INTO str_res RESPECTING BLANKS.
          ENDIF.
          divisor = divisor + 1.
        ENDWHILE.

        MESSAGE str_res TYPE 'I'.
      WHEN OTHERS.
    ENDCASE.

  ENDMETHOD.

  METHOD on_toolbar.
    DATA ls_button TYPE stb_button.
    ls_button-butn_type = 3.
    INSERT ls_button INTO TABLE e_object->mt_toolbar.

    CLEAR ls_button.
    ls_button-function = 'MIDDLE'.
    ls_button-icon = icon_abap.
    ls_button-quickinfo = 'Get Middle Number'.
    ls_button-butn_type = 0.
    ls_button-text = 'mid num'.
    INSERT ls_button INTO TABLE e_object->mt_toolbar.
  ENDMETHOD.

  METHOD on_user_command.
    CASE e_ucomm.
      WHEN 'MIDDLE'.
        DATA: lt_select_data TYPE lvc_t_row,
              ls_select_data TYPE lvc_s_row,
              ls_data LIKE gs_num,
              lt_data LIKE gt_num.

        CALL METHOD go_alv->get_selected_rows
          IMPORTING
            et_index_rows = lt_select_data
            .

        IF lt_select_data IS NOT INITIAL.
          LOOP AT lt_select_data INTO ls_select_data.
            READ TABLE gt_num INTO ls_data INDEX ls_select_data-index.
            IF sy-subrc = 0.
              APPEND ls_data TO lt_data.
            ENDIF.
          ENDLOOP.

          SORT lt_data BY num.

          DATA: mid_num LIKE gs_num,
                selected_sz TYPE I.

          selected_sz = ( lines( lt_data ) + 1 ) DIV 2. " 1 based니까 올림

          READ TABLE lt_data INTO mid_num INDEX selected_sz.

          MESSAGE '중앙값입니다~' && mid_num-num TYPE 'I'.
        ENDIF.

      WHEN OTHERS.
    ENDCASE.
  ENDMETHOD.
ENDCLASS.
