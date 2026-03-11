*&---------------------------------------------------------------------*
*& Include MZMDPB30_005_TOP                         - Module Pool      SAPMZMDPB30_005
*&---------------------------------------------------------------------*
PROGRAM SAPMZMDPB30_005.

TABLES: sdyn_book.

DATA: ok_code TYPE sy-ucomm,
      flag TYPE I,
      gv_answer TYPE C. "신호등 버튼으로 화면 이동시 팝업에서 1, 2, 'A'를 받을 변수
