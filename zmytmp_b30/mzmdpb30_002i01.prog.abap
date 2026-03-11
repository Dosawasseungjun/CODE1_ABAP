*&---------------------------------------------------------------------*
*& Include          MZMDPB30_002I01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0100 INPUT.

*DATA: input TYPE SMEAL-carrid.
*MOVE SMEAL-carrid TO input.

SELECT *
  INTO TABLE gv_tab
  FROM SMEAL
  WHERE carrid = SMEAL-carrid.

IF sy-subrc = 0.
  cl_demo_output=>display( gv_tab ).
ENDIF.
ENDMODULE.
