*&---------------------------------------------------------------------*
*& Report YPROGB30_0002
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT YPROGB30_0002.

*PARAMETERS pa_num TYPE i.
*
*DATA result TYPE i.
*
*MOVE pa_num TO result.
*
*ADD 10 TO result.
*
*WRITE: '원래 값', pa_num.
*
*NEW-LINE.
*
*WRITE: '10이 더해진 값: ', result.

PARAMETERS pv_name(10) TYPE C.

WRITE: pv_name, '**trainee can learn ABAP programming.**'(WEL).
