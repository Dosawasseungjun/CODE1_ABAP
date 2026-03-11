*&---------------------------------------------------------------------*
*& Include          MZB30001_I01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0100 INPUT.
  CASE input01.
    WHEN 'X'.
      SELECT SINGLE carrid connid cityfrom cityto
        INTO CORRESPONDING FIELDS OF sdyn_conn
        FROM spfli
        WHERE carrid = sdyn_conn-carrid
        AND connid = sdyn_conn-connid.
    WHEN 'E'.
      LEAVE TO SCREEN 0.
    WHEN OTHERS.
      MESSAGE 'X를 입력해보시덩가' TYPE 'I'.
  ENDCASE.
ENDMODULE.
