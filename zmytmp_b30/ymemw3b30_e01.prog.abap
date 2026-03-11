*&---------------------------------------------------------------------*
*& Include          YMEMW3B30_E01
*&---------------------------------------------------------------------*

INITIALIZATION.


START-OF-SELECTION.
  PERFORM get_data.
  PERFORM find_prime.
  PERFORM prime_color.

  CALL SCREEN 100.
