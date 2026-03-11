FUNCTION Z_BC400_B30_FLIGHTLIST_GET.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(IV_CARRID) TYPE  S_CARR_ID
*"     REFERENCE(IV_CONNID) TYPE  S_CONN_ID
*"  EXPORTING
*"     REFERENCE(ET_FLIGHTS) TYPE  BC400_T_FLIGHTS
*"  EXCEPTIONS
*"      NO_DATA
*"----------------------------------------------------------------------

DATA: ls_flight TYPE bc400_s_flight.

*SELECT *
*  FROM sflight
*  INTO CORRESPONDING FIELDS OF ls_flight
*  WHERE carrid = iv_carrid AND connid = iv_connid.
*    ls_flight-percentage = ls_flight-seatsocc * 100 / ls_flight-seatsmax.
*    APPEND ls_flight TO et_flights.
*ENDSELECT.

SELECT *
  FROM sflight
  INTO CORRESPONDING FIELDS OF TABLE et_flights
  WHERE carrid = iv_carrid AND connid = iv_connid.

IF sy-subrc <> 0.
  RAISE no_data.
ELSE.
  LOOP AT et_flights INTO ls_flight.
    ls_flight-percentage = ls_flight-seatsocc * 100 / ls_flight-seatsmax.
    MODIFY et_flights FROM ls_flight INDEX sy-tabix TRANSPORTING percentage.
  ENDLOOP.
  SORT et_flights BY percentage DESCENDING.
ENDIF.

ENDFUNCTION.
