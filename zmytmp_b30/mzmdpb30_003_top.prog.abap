*&---------------------------------------------------------------------*
*& Include MZMDPB30_003_TOP                         - Module Pool      SAPMZMDPB30_003
*&---------------------------------------------------------------------*
PROGRAM SAPMZMDPB30_003.

TABLES: zscarrflight_b30.

DATA: ok_code TYPE sy-ucomm,
      rad01 TYPE xfeld VALUE 'X',
      rad02 TYPE xfeld,
      rad03 TYPE xfeld,
      now_mode TYPE string VALUE 'View mode'.
