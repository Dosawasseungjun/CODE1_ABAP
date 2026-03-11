*&---------------------------------------------------------------------*
*& Include          YPROGB30_0004_TOP
*&---------------------------------------------------------------------*

DATA: gs_flight TYPE dv_flights,
      gt_flight TYPE TABLE OF dv_flights.

SELECT-OPTIONS: so_car FOR gs_flight-carrid,
                so_con FOR gs_flight-connid,
                so_date FOR gs_flight-fldate.

SELECTION-SCREEN BEGIN OF BLOCK inp_chk.

SELECTION-SCREEN BEGIN OF BLOCK blk1 WITH FRAME TITLE text-001.
  PARAMETERS: pa_rad1 RADIOBUTTON GROUP rad,
              pa_rad2 RADIOBUTTON GROUP rad,
              pa_rad3 RADIOBUTTON GROUP rad DEFAULT 'X'.

  PARAMETERS : pa_ctry LIKE gs_flight-countryfr.

SELECTION-SCREEN END OF BLOCK blk1.

SELECTION-SCREEN END OF BLOCK inp_chk.
