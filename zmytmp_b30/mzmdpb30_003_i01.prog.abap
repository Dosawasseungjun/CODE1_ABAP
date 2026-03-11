*&---------------------------------------------------------------------*
*& Include          MZMDPB30_003_I01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0100 INPUT.
CASE ok_code.
  WHEN 'CHBTN01'.
    CALL SCREEN 200.
  WHEN 'BACK' OR 'EXIT' OR 'CANCEL'.
    LEAVE TO SCREEN 0.
  WHEN OTHERS.
ENDCASE.

CLEAR ok_code.
ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0200  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0200 INPUT.
CASE ok_code.
  WHEN 'BACK' OR 'EXIT' OR 'CANCEL'.
    LEAVE TO SCREEN 0.
  WHEN 'RADIO01'.
    CASE 'X'.
      WHEN RAD01.
        now_mode = 'View mode'.
      WHEN RAD02.
        now_mode = 'Maintain flights'.
      WHEN OTHERS.
        now_mode = 'Maintain bookings'.
    ENDCASE.
  WHEN OTHERS.
ENDCASE.
CLEAR ok_code.
ENDMODULE.
