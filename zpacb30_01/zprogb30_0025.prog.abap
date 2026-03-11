*&---------------------------------------------------------------------*
*& Report ZPROGB30_0025
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zprogb30_0025.

DATA: BEGIN OF ls_flight,
        carrid   TYPE s_carr_id,
        connid   TYPE s_conn_id,
        carrname TYPE s_carrname,
        cityfrom TYPE s_from_cit,
      END OF ls_flight.

DATA: lt_flight LIKE TABLE OF ls_flight.

SELECT a~carrid b~connid a~carrname b~cityfrom
  INTO TABLE lt_flight
  FROM scarr AS a LEFT OUTER JOIN spfli AS b
    ON a~carrid = b~carrid
  WHERE a~carrid BETWEEN 'NG' AND 'UA'.

SORT lt_flight BY carrid.

IF sy-subrc = 0.
  LOOP AT lt_flight INTO ls_flight.
    WRITE:/ ls_flight-carrid,
            ls_flight-connid,
            ls_flight-carrname,
            ls_flight-cityfrom.
  ENDLOOP.
ENDIF.
