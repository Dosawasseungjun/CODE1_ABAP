*&---------------------------------------------------------------------*
*& Include          MZB30004_I01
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
    WHEN 'MOVE'.
      SET SCREEN 200.
      LEAVE SCREEN.
      "LEAVE SCREEN TO 200. 과 동일
    WHEN 'REMARK'.
       MESSAGE 'Remark Menu chosen' TYPE 'I'.
       CALL SCREEN 110
       STARTING AT 5 5
       ENDING AT 50 10.
    WHEN 'EXIT' OR 'CANCEL'.
      LEAVE PROGRAM.
    WHEN 'RADIO1'.
      CASE 'X'.
        WHEN RAD01.
          MESSAGE 'RADIO BTN 1번 클릭' TYPE 'I'.
        WHEN RAD02.
          MESSAGE 'RADIO BTN 2번 클릭' TYPE 'I'.
        WHEN OTHERS.
          MESSAGE 'RADIO BTN 3번 클릭' TYPE 'I'.
      ENDCASE.
    WHEN 'CHBTN01'.
      PERFORM change_btn(sapmzb30004)
        CHANGING icon_text1.
    WHEN 'CHECK1'.
      IF CHK01 = 'X'.
        MESSAGE 'CHECK BOX 1번 클릭' TYPE 'I'.
      ENDIF.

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
      MESSAGE 'OK Clicked' TYPE 'I'.
    WHEN 'CLOSE'.
      MESSAGE 'CLOSE Clicked' TYPE 'I'.
    WHEN 'EISP'.
      MESSAGE 'EISP Clicked' TYPE 'I'.
    WHEN OTHERS.
  ENDCASE.
ENDMODULE.
