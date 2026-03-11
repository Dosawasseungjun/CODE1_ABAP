*&---------------------------------------------------------------------*
*& Report ZPROGB30_0015
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZPROGB30_0015.

DATA: gs_flight TYPE sflight,
      gt_flight LIKE STANDARD TABLE OF gs_flight WITH NON-UNIQUE KEY carrid connid fldate.

gs_flight-carrid = 'AA'.
gs_flight-connid = '0017'.
gs_flight-fldate = '20250501'.
gs_flight-price = '10000'.
gs_flight-currency = 'USD'.
gs_flight-seatsmax = 400.
gs_flight-seatsocc = 200.
APPEND gs_flight TO gt_flight.

gs_flight-carrid = 'AZ'.
gs_flight-connid = '0064'.
gs_flight-fldate = '20260501'.
gs_flight-price = '2500'.
gs_flight-currency = 'EUR'.
gs_flight-seatsmax = 550.
gs_flight-seatsocc = 220.
APPEND gs_flight TO gt_flight.

gs_flight-carrid = 'BB'.
gs_flight-connid = '0012'.
gs_flight-fldate = '20240501'.
gs_flight-price = '25040'.
gs_flight-currency = 'USD'.
gs_flight-seatsmax = 500.
gs_flight-seatsocc = 20.
APPEND gs_flight TO gt_flight.

gs_flight-carrid = 'DL'.
gs_flight-connid = '0061'.
gs_flight-fldate = '20270501'.
gs_flight-price = '1500'.
gs_flight-currency = 'EUR'.
gs_flight-seatsmax = 550.
gs_flight-seatsocc = 220.
APPEND gs_flight TO gt_flight.

gs_flight-carrid = 'XL'.
gs_flight-connid = '0033'.
gs_flight-fldate = '20260201'.
gs_flight-price = '111500'.
gs_flight-currency = 'KRW'.
gs_flight-seatsmax = 300.
gs_flight-seatsocc = 280.
APPEND gs_flight TO gt_flight.


*READ TABLE gt_flight INTO gs_flight INDEX 1.
READ TABLE gt_flight INTO gs_flight WITH TABLE KEY carrid = 'AA' connid = '0017' fldate = '20250501'.

gs_flight-price = '9500'.
gs_flight-seatsmax = 555.

*MODIFY gt_flight FROM gs_flight INDEX 1.
*MODIFY TABLE gt_flight FROM gs_flight. "key에 맞춰서 알아서 수정(키가 일치하면 변경)
*MODIFY gt_flight FROM gs_flight TRANSPORTING price seatsmax WHERE carrid = 'AA'. " 내가 원하는 필드만 수정
MODIFY gt_flight FROM gs_flight INDEX 1 TRANSPORTING price seatsmax. " 내가 원하는 필만 수정 - index이용

CLEAR gs_flight.

READ TABLE gt_flight INTO gs_flight WITH TABLE KEY carrid = 'AA' connid = '0017' fldate = '20250501'.

* Internal table에서 데이터 삭제
* DELETE <itab> <condition>

*DELETE gt_flight INDEX 1.
*DELETE gt_flight FROM 3. " 3부터 다 삭제
*DELETE gt_flight TO 3. " 처음부터 3까지 삭제
*DELETE gt_flight FROM 2 TO 4. "index 2~4 삭제
DELETE gt_flight WHERE carrid = 'AA'. "Key 범위 지정하여 삭제

IF sy-subrc = 0.
  LOOP AT gt_flight INTO gs_flight.
  WRITE: / gs_flight-carrid,
           gs_flight-connid,
           gs_flight-fldate,
           gs_flight-price,
           gs_flight-currency,
           gs_flight-seatsmax.
ENDLOOP.
ENDIF.
