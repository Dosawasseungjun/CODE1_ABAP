*&---------------------------------------------------------------------*
*& Include          ZPROGB30_0029_I01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0100 INPUT.
  DATA: lt_select_data TYPE lvc_t_row,
          ls_select_data TYPE lvc_s_row,
          lt_data LIKE gt_data,
          ls_data LIKE gs_data.
CASE ok_code.
  WHEN 'SEARCH'.
    PERFORM SET_FILTER.
  WHEN 'SELECT'.
    CALL METHOD go_alv->get_selected_rows
      IMPORTING
        et_index_rows = lt_select_data
        .
    IF lt_select_data IS NOT INITIAL.
      LOOP AT lt_select_data INTO ls_select_data.
        READ TABLE gt_data INTO ls_data INDEX ls_select_data-index.
        IF sy-subrc = 0.
          APPEND ls_data TO lt_data.
        ENDIF.
      ENDLOOP.

      cl_demo_output=>display( lt_data ).
    ELSE.
      MESSAGE 'Please select record' TYPE 'E'.
    ENDIF.
  WHEN 'EDIT'.
    PERFORM set_edit_rows.
  WHEN 'BACK'.
    LEAVE TO SCREEN 0.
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
