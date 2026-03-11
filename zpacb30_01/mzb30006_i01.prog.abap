*&---------------------------------------------------------------------*
*& Include          MZB30006_I01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0100 INPUT.
CASE ok_code.
  " activetab에 들어가는 내용은 tab의 fucntion code임
*  WHEN 'TABFC1'.
*    tab_strip-activetab = 'TABFC1'.
*  WHEN 'TABFC2'.
*    tab_strip-activetab = 'TABFC2'.
*  WHEN 'TABFC3'.
*    tab_strip-activetab = 'TABFC3'.
    "만약 TAB 버튼 이름과 Funccode 이름을 동일하게 줬다면
  WHEN 'TAB1' OR 'TAB2' OR 'TAB3'.
    tab_strip-activetab = ok_code.
  WHEN 'CHBTN01' OR 'GO200'.
    CALL SCREEN 200.
  WHEN 'BACK'.
    LEAVE TO SCREEN 0.
  WHEN 'EXIT' OR 'CANCEL'.
    LEAVE PROGRAM.
  WHEN OTHERS.
ENDCASE.
ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0200  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0200 INPUT.
CASE ok_code.
  WHEN 'BACK'.
    LEAVE TO SCREEN 0.
  WHEN 'EXIT' OR 'CANCEL'.
    LEAVE PROGRAM.
  WHEN OTHERS.
ENDCASE.
ENDMODULE.
