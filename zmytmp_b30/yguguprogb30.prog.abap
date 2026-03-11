*&---------------------------------------------------------------------*
*& Report YGUGUPROGB30
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT YGUGUPROGB30.

PARAMETERS: pa_int TYPE I.

IF pa_int < 2.
  MESSAGE i001(ZMCB30_000).
ELSEIF pa_int > 9.
  MESSAGE i002(ZMCB30_001).
ELSE.
  WRITE: 5(10) pa_int, '단 :'. "x(y) x번째 위치부터 y자리
  ULINE.
  DO 9 TIMES.
    DATA gv_result TYPE I.
    gv_result = sy-index * pa_int.
    WRITE: 10(2) pa_int, 12(2) ' X ', 15(2) sy-index,16(2) ' = ', 19(2) gv_result.
    NEW-LINE.
  ENDDO.
ENDIF.
