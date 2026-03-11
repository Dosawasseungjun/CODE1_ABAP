*&---------------------------------------------------------------------*
*& Include          YPROGB30_0016_I01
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
  WHEN 'INSERT'.
    gv_flag = 'X'.
    CLEAR ztmycarrier_b30.
    CALL SCREEN 110 STARTING AT 5 5 ENDING AT 80 30.
    PERFORM refresh_alv CHANGING go_alv.
  WHEN 'UPDATE'.
    gv_flag = ''.
    CLEAR ztmycarrier_b30.
    DATA: lv_row TYPE I,
          lv_data LIKE gs_data.
    CALL METHOD go_alv->get_current_cell
      IMPORTING
        e_row     = lv_row
*        e_value   =
*        e_col     =
*        es_row_id =
*        es_col_id =
*        es_row_no =
        .
    IF lv_row IS NOT INITIAL.
      READ TABLE gt_data INTO lv_data INDEX lv_row.
      IF sy-subrc = 0.
        ztmycarrier_b30 = lv_data.
      ENDIF.
    ENDIF.

    CALL SCREEN 110 STARTING AT 5 5 ENDING AT 80 30.
    PERFORM refresh_alv CHANGING go_alv.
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
  WHEN 'CANCEL' OR 'CANC'.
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
    DATA: ls_data LIKE gs_data.
    ls_data = ztmycarrier_b30.
    IF gv_flag = 'X'.
      ls_data-ernam = sy-uname.
      ls_data-erdat = sy-datum.
      ls_data-erzet = sy-uzeit.
    ELSE.
      ls_data-aenam = sy-uname.
      ls_data-aedat = sy-datum.
      ls_data-aezet = sy-uzeit.
    ENDIF.
    MODIFY ztmycarrier_b30 FROM ls_data.

    PERFORM get_data.
    MESSAGE '변경 완료' TYPE 'I'.


    LEAVE TO SCREEN 0.

  WHEN 'CANCEL'.
    LEAVE TO SCREEN 0.
  WHEN OTHERS.
ENDCASE.
ENDMODULE.
