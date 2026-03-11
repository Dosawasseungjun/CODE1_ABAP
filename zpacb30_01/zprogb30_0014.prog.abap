*&---------------------------------------------------------------------*
*& Report ZPROGB30_0014
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZPROGB30_0014.

*DATA: gs_flight TYPE sflight.
*DATA: gt_flight LIKE TABLE OF gs_flight.
*
*gs_flight-carrid = 'AA'.
*gs_flight-connid = '0017'.
*gs_flight-fldate = '20250501'.
*gs_flight-price = '10000'.
*gs_flight-currency = 'USD'.
*gs_flight-seatsmax = 400.
*gs_flight-seatsocc = 200.
*APPEND gs_flight TO gt_flight.
*
*gs_flight-carrid = 'AA'.
*gs_flight-connid = '0017'.
*gs_flight-fldate = '20260501'.
*gs_flight-price = '2500'.
*gs_flight-currency = 'EUR'.
*gs_flight-seatsmax = 550.
*gs_flight-seatsocc = 220.
*APPEND gs_flight TO gt_flight.
*
*gs_flight-carrid = 'AA'.
*gs_flight-connid = '0064'.
*gs_flight-fldate = '20251121'.
*gs_flight-price = '250000'.
*gs_flight-currency = 'KRW'.
*gs_flight-seatsmax = 300.
*gs_flight-seatsocc = 300.
*INSERT gs_flight INTO TABLE gt_flight.
*
*gs_flight-carrid = 'AC'.
*gs_flight-connid = '0064'.
*gs_flight-fldate = '20221121'.
*gs_flight-price = '2500'.
*gs_flight-currency = 'EUR'.
*gs_flight-seatsmax = 100.
*gs_flight-seatsocc = 50.
*INSERT gs_flight INTO gt_flight INDEX 1.
*
*LOOP AT gt_flight INTO gs_flight.
*  WRITE: / gs_flight-carrid, gs_flight-connid, gs_flight-fldate,
*           gs_flight-price, gs_flight-currency, gs_flight-seatsmax, gs_flight-seatsocc.
*ENDLOOP.

**********************************************************************

DATA: gs_a TYPE ZSCLB30_DEMO,
      gt_itab LIKE TABLE OF gs_a.

gs_a-carrid = 'AA'.

* gs_a에 VALUE 연산자로 한 번에 값 할당
gs_a = VALUE #(
  carrid    = 'AC'
  connid    = '0064'
  carrname = 'goodgood!!'
  fldate    = '20221121'
  price     = '2500'
  currency  = 'EUR'
  seatsmax  = 100
  seatsocc  = 50
  seatsmax_b = 50
  seatsocc_b = 40
  seatsmax_f = 20
  seatsocc_f = 20
).
APPEND gs_a TO gt_itab.

gs_a = VALUE #(
  carrid    = 'AA'
  connid    = '0017'
  carrname = 'badbadTT'
  fldate    = '20251121'
  price     = '25000'
  currency  = 'USD'
  seatsmax  = 400
  seatsocc  = 350
  seatsmax_b = 150
  seatsocc_b = 140
  seatsmax_f = 20
  seatsocc_f = 10
).
APPEND gs_a TO gt_itab.

gs_a = VALUE #(
  carrid    = 'DL'
  connid    = '0117'
  carrname = 'nicenice'
  fldate    = '20251221'
  price     = '250000'
  currency  = 'USD'
  seatsmax  = 500
  seatsocc  = 350
  seatsmax_b = 200
  seatsocc_b = 140
  seatsmax_f = 30
  seatsocc_f = 10
).
INSERT gs_a INTO gt_itab INDEX 1.

LOOP AT gt_itab INTO gs_a.
  WRITE: / gs_a-carrid,
           gs_a-connid,
           gs_a-fldate,
           gs_a-carrname,
           gs_a-price,
           gs_a-currency,
           gs_a-seatsmax.
ENDLOOP.
