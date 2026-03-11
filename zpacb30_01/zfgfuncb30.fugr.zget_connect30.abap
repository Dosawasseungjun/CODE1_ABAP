FUNCTION ZGET_CONNECT30.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(IV_CARRID) TYPE  S_CARR_ID
*"  EXPORTING
*"     REFERENCE(ET_CONNECT) TYPE  BC400_T_CONNECTIONS
*"  EXCEPTIONS
*"      NO_DATA
*"----------------------------------------------------------------------

DATA: ls_connect TYPE BC400_S_CONNECTION.

SELECT CARRID CONNID CITYFROM AIRPFROM CITYTO AIRPTO FLTIME DEPTIME ARRTIME
  INTO TABLE ET_CONNECT
  FROM SPFLI
  WHERE CARRID = IV_CARRID.

IF sy-subrc <> 0.
  RAISE NO_DATA. "Exception NO_DATA 실행
ENDIF.

ENDFUNCTION.
