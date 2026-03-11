*&---------------------------------------------------------------------*
*& Include          MZMENW1B30_I01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0100 INPUT.
CASE ok_code.
  WHEN 'CHBTN01'.
    ADD per_mileage TO now_mileage.
  WHEN 'CHBTN02'.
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
  WHEN 'CHBTN03'.
    CASE 'X'.
      WHEN RAD100.
        PERFORM perchase USING 100.
      WHEN RAD500.
        PERFORM perchase USING 500.
      WHEN RAD1000.
        PERFORM perchase USING 1000.
      WHEN RAD3000.
        PERFORM perchase USING 3000.
      WHEN RAD5000.
        PERFORM perchase USING 5000.
      WHEN RAD10000.
        PERFORM perchase USING 10000.
      WHEN OTHERS.
    ENDCASE.
  WHEN 'BACK' OR 'EXIT' OR 'CANCEL'.
    LEAVE TO SCREEN 0.
  WHEN OTHERS.
ENDCASE.
CLEAR ok_code.
ENDMODULE.
