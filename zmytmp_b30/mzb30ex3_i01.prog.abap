*&---------------------------------------------------------------------*
*& Include          MZB30EX3_I01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0100 INPUT.
IF input01 = 'T'.
  CALL SCREEN 150
    STARTING AT 5 5
    ENDING AT 50 30.
ENDIF.
CASE ok_code.
  WHEN 'BACK' OR 'EXIT' OR 'CANCEL'.
    LEAVE TO SCREEN 0.
ENDCASE.
CLEAR ok_code.
CLEAR input01.
ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0150  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0150 INPUT.
CASE ok_code.
  WHEN 'OK'.
    MESSAGE 'OK 버튼이 눌렸네요' TYPE 'I'.
  WHEN 'CLOSE'.
    MESSAGE 'CLOSE 버튼이 눌렸네요' TYPE 'I'.
  WHEN OTHERS.
ENDCASE.
ENDMODULE.
