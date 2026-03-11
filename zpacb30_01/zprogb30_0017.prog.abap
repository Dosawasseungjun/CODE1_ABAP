*&---------------------------------------------------------------------*
*& Report ZPROGB30_0017
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZPROGB30_0017.

DATA: gs_data TYPE bc400_s_flight,
      gt_data TYPE TABLE OF bc400_s_flight.

DATA: gt_hline TYPE TABLE OF bc400_s_flight WITH HEADER LINE.

SELECT carrid connid fldate seatsmax seatsocc
  FROM sflight
  INTO TABLE gt_data
  WHERE carrid = 'AA'.

" 1) 만약 sy-subrc가 0 이라면, gt_data를 LOOP 돌면서 Percentage를 계산하여 MODIFY를 이용해 반영한다.

IF sy-subrc = 0.
  LOOP AT gt_data INTO gs_data.
    gs_data-percentage = gs_data-seatsocc * 100 / gs_data-seatsmax.
    MODIFY TABLE gt_data FROM gs_data.
  ENDLOOP.
ENDIF.

CLEAR gs_data.
SORT gt_data BY percentage.

" 2) Percentage 80 이상만 출력.
CONSTANTS pivot TYPE I VALUE 80.
LOOP AT gt_data INTO gs_data.
  IF gs_data-percentage > pivot .
    WRITE: / gs_data-carrid, gs_data-connid, gs_data-fldate, gs_data-seatsocc, gs_data-seatsmax, gs_data-percentage.
  ENDIF.
ENDLOOP.
