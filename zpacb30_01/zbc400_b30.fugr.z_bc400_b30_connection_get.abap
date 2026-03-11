FUNCTION Z_BC400_B30_CONNECTION_GET.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(IV_CARRID) TYPE  S_CARR_ID
*"     REFERENCE(IV_CONNID) TYPE  S_CONN_ID
*"  EXPORTING
*"     REFERENCE(ES_CONNECTION) TYPE  BC400_S_CONNECTION
*"  EXCEPTIONS
*"      NO_DATA
*"----------------------------------------------------------------------

*SELECT SINGLE CARRID CONNID CITYFROM AIRPFROM CITYTO AIRPTO FLTIME DEPTIME ARRTIME
*  FROM spfli
*  INTO es_connection
*  WHERE carrid = iv_carrid AND connid = iv_connid.

SELECT SINGLE *
  FROM spfli
  INTO CORRESPONDING FIELDS OF es_connection
  WHERE carrid = iv_carrid AND connid = iv_connid.

IF sy-subrc <> 0.
  RAISE no_data.
ENDIF.



ENDFUNCTION.
