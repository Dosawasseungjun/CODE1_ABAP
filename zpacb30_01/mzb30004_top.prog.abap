*&---------------------------------------------------------------------*
*& Include MZB30004_TOP                             - Module Pool      SAPMZB30004
*&---------------------------------------------------------------------*
PROGRAM sapmzb30004.


DATA: ok_code    TYPE sy-ucomm,
      gs_flight  TYPE sflight,
      iconfield1 TYPE icons-text,
      iconfield2 TYPE icons-text,
      icon_text1 TYPE string VALUE 'ICON_ISO_CODE'.

DATA: CHK01 TYPE XFELD,
      CHK02 TYPE C,
      CHK03(1) TYPE C,

      RAD01 TYPE C VALUE 'X',
      RAD02 TYPE XFELD,
      RAD03 TYPE XFELD,

      RAD04 TYPE XFELD VALUE 'X',
      RAD05 TYPE XFELD.

" ICON_ISO_CODE, ICON_CAR
