*&---------------------------------------------------------------------*
*& Include          YPROGB30_0013_E01
*&---------------------------------------------------------------------*

INITIALIZATION.

AT SELECTION-SCREEN ON BLOCK blk1.
  IF so_car IS INITIAL AND so_con IS INITIAL AND so_fdt IS INITIAL.
    MESSAGE e003(ZMCB30).
  ENDIF.

START-OF-SELECTION.
  PERFORM get_data.
  CALL SCREEN 100.
