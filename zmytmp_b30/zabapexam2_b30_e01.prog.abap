*&---------------------------------------------------------------------*
*& Include          ZABAPEXAM2_B30_E01
*&---------------------------------------------------------------------*

INITIALIZATION.

AT SELECTION-SCREEN ON BLOCK blk1.
   PERFORM get_data.
   PERFORM get_menu_data.
   PERFORM get_menu_alv_data.

START-OF-SELECTION.
  CALL SCREEN 100.
