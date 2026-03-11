*&---------------------------------------------------------------------*
*& Include          MZEXB30001_O01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Module STATUS_0100 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE status_0100 OUTPUT.
 SET PF-STATUS 'S100'.
 SET TITLEBAR 'T100' WITH sy-datum.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module LOOP_MYSCREEN OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE loop_myscreen OUTPUT.
  LOOP AT SCREEN.
    IF screen-group1 = 'CAR'.
      IF gv_mod = 0.
        screen-invisible = 0.
        screen-input = 1.
      ELSE.
        screen-invisible = 1.
        screen-input = 0.
      ENDIF.
    ELSEIF screen-group2 = 'FLT'.
      IF gv_mod = 1.
        screen-invisible = 0.
        screen-input = 1.
      ELSE.
        screen-invisible = 1.
        screen-input = 0.
      ENDIF.
    ENDIF.

    MODIFY SCREEN.
  ENDLOOP.
ENDMODULE.
