FUNCTION Z_BC400_B30_FLIGHTLIST_GET_OPT.
*"--------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(IV_CARRID) TYPE  S_CARR_ID
*"     REFERENCE(IV_CONNID) TYPE  S_CONN_ID
*"  EXPORTING
*"     REFERENCE(ET_FLIGHTS) TYPE  BC400_T_FLIGHTS
*"  EXCEPTIONS
*"      NO_DATA
*"--------------------------------------------------------------------

DATA: ls_flight TYPE bc400_s_flight.

SELECT *
  FROM sflight
  INTO CORRESPONDING FIELDS OF ls_flight
  WHERE carrid = iv_carrid AND connid = iv_connid.
    ls_flight-percentage = ls_flight-seatsocc * 100 / ls_flight-seatsmax.
    APPEND ls_flight TO et_flights.
ENDSELECT.

IF sy-subrc <> 0.
  RAISE no_data.
ELSE.
  SORT et_flights BY percentage DESCENDING.
ENDIF.

ENDFUNCTION.
