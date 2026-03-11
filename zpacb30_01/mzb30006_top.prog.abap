*&---------------------------------------------------------------------*
*& Include MZB30006_TOP                             - Module Pool      SAPMZB30006
*&---------------------------------------------------------------------*
PROGRAM SAPMZB30006.

DATA: ok_code TYPE sy-ucomm,
      rad01 TYPE xfeld VALUE 'X',
      rad02 TYPE xfeld,
      rad03 TYPE xfeld,
      chk01 TYPE xfeld,
      chk02 TYPE xfeld.

DATA: gv_dynnr TYPE sy-dynnr, "스크린 번호가 들어갈 변수
      gv_dynnr2 TYPE sy-dynnr,
      gv_dynnr3 TYPE sy-dynnr,
      gv_tabdynnr TYPE sy-dynnr.

CONTROLS: tab_strip TYPE TABSTRIP.
