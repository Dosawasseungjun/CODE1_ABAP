*&---------------------------------------------------------------------*
*& Include          YPROGB30_0006_TOP
*&---------------------------------------------------------------------*

DATA: gs_flight TYPE dv_flights.

PARAMETERS: pa_name(3) TYPE c.

SELECT-OPTIONS : so_car FOR gs_flight-carrid,
                 so_con FOR gs_flight-connid.

SELECTION-SCREEN SKIP 3.

SELECTION-SCREEN BEGIN OF BLOCK blk1 WITH FRAME TITLE TEXT-001.
  SELECTION-SCREEN SKIP 1.

  SELECTION-SCREEN BEGIN OF LINE.
    SELECTION-SCREEN COMMENT 1(20) TEXT-002.
    SELECTION-SCREEN COMMENT 30(7) TEXT-abp.
    PARAMETERS: pa_abp AS CHECKBOX.
    SELECTION-SCREEN COMMENT 50(7) TEXT-fio.
    PARAMETERS: pa_fio AS CHECKBOX.
  SELECTION-SCREEN END OF LINE.

  SELECTION-SCREEN SKIP 1.

  SELECTION-SCREEN BEGIN OF BLOCK subblk WITH FRAME TITLE TEXT-003.
    PARAMETERS: pa_rad1 RADIOBUTTON GROUP rad,
                pa_rad2 RADIOBUTTON GROUP rad,
                pa_rad3 RADIOBUTTON GROUP rad DEFAULT 'X'.
  SELECTION-SCREEN END OF BLOCK subblk.
SELECTION-SCREEN END OF BLOCK blk1.
