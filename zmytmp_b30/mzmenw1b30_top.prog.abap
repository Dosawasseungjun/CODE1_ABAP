*&---------------------------------------------------------------------*
*& Include MZMENW1B30_TOP                           - Module Pool      SAPMZMEMW1B30
*&---------------------------------------------------------------------*
PROGRAM SAPMZMEMW1B30.

DATA: ok_code TYPE sy-ucomm,
      input01 TYPE string,
      input02 TYPE string,
      now_mileage TYPE I VALUE 0,
      per_mileage TYPE I VALUE 10,

      rad100 TYPE xfeld VALUE 'X',
      rad500 TYPE xfeld,
      rad1000 TYPE xfeld,
      rad3000 TYPE xfeld,
      rad5000 TYPE xfeld,
      rad10000 TYPE xfeld,
      input03 TYPE string.
