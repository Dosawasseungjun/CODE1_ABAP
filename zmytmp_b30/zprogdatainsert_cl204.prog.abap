*&---------------------------------------------------------------------*
*& Report ZPROGDATAINSERT_CL204
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZPROGDATAINSERT_CL204.

DATA: lt_flight TYPE TABLE OF sflight,
      lt_book TYPE TABLE OF sbook,
      lt_custom TYPE TABLE OF scustom,
      lt_scarr TYPE TABLE OF scarr,
      lt_spfli TYPE TABLE OF spfli.

DELETE FROM ZTSFLIGHT_CL204.

SELECT *
  FROM sflight
  INTO TABLE lt_flight
  WHERE seatsmax <> 0.

SELECT *
  FROM sbook
  INTO TABLE lt_book.

SELECT *
  FROM scustom
  INTO TABLE lt_custom.

SELECT *
  FROM scarr
  INTO TABLE lt_scarr.

SELECT *
  FROM spfli
  INTO TABLE lt_spfli.

MODIFY ZTSFLIGHT_CL204 FROM TABLE lt_flight.
MODIFY ZTSBOOK_CL204 FROM TABLE lt_book.
MODIFY ZTSCUSTOM_CL204 FROM TABLE lt_custom.
MODIFY ZTSCARR_CL204 FROM TABLE lt_scarr.
MODIFY ZTSPFLI_CL204 FROM TABLE lt_spfli.

IF sy-subrc = 0.
  WRITE: '성공했어요'.
ELSE.
  WRITE: '실패 ㅠ'.
ENDIF.
