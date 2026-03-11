*&---------------------------------------------------------------------*
*& Report ZPROGB30_CALLED
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZPROGB30_CALLED.

DATA: gt_sflight TYPE TABLE OF sflight,
      gs_sflight LIKE LINE OF gt_sflight.

PARAMETERS: pa_car TYPE s_carr_id MEMORY ID CAR1.

SELECT-OPTIONS: so_con FOR gs_sflight-connid MEMORY ID CON1.

" ABAP Memory Import
*IMPORT
*  s1 TO so_con
*  p1 to pa_car
*  FROM MEMORY ID 'CARCON'.


START-OF-SELECTION.
  SELECT *
    FROM sflight
    INTO TABLE gt_sflight
    WHERE carrid = pa_car
      AND connid IN so_con.

  IF sy-subrc = 0.
    LOOP AT gt_sflight INTO gs_sflight.
      WRITE:/ gs_sflight-carrid,
              gs_sflight-connid,
              gs_sflight-fldate,
              gs_sflight-seatsmax,
              gs_sflight-seatsocc.
      CLEAR: gs_sflight.
    ENDLOOP.
  ELSE.
    WRITE:/ 'No data'.
  ENDIF.
