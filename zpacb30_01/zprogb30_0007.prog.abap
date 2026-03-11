*&---------------------------------------------------------------------*
*& Report ZPROGB30_0007
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZPROGB30_0007.


CONSTANTS: GC_QF TYPE S_CARR_ID VALUE 'QF'.

DATA: GV_CARRID1 TYPE S_CARR_ID,
      GV_CARRID2 TYPE S_CARR_ID VALUE 'LH',
      GV_COUNT   TYPE I.

BREAK-POINT. "해당 라인에 브레이크 포인트 걸어버리기!

MOVE GC_QF TO GV_CARRID1.
GV_CARRID2 = GV_CARRID1.

ADD 1 TO gv_count.
gv_count = gv_count + 1.

clear: gv_count, gv_carrid1, gv_carrid2.

WRITE: 'END', gv_count.
