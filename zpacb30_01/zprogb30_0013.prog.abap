*&---------------------------------------------------------------------*
*& Report ZPROGB30_0013
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZPROGB30_0013.


TYPES: BEGIN OF ty_line,
         carrid TYPE sflight-carrid,
         connid TYPE sflight-connid,
         carrname TYPE scarr-carrname,
       END OF ty_line.

**********************************************************************
* Standard table 선언

*DATA: lt_tabl TYPE STANDARD TABLE OF ty_line WITH DEFAULT KEY,
*      lt_tabl2 TYPE STANDARD TABLE OF ty_line WITH NON-UNIQUE KEY carrid connid,
*      ls_line TYPE ty_line. "work-area(wa)
*
*ls_line-carrid = 'AA'.
*ls_line-connid = '0017'.
*ls_line-carrname = 'Add Data'.
*APPEND ls_line TO lt_tabl2.
*
*ls_line-carrid = 'BB'.
*ls_line-connid = '0064'.
*ls_line-carrname = 'Add Data 2'.
*APPEND ls_line TO lt_tabl2.
*
*ls_line-carrid = 'AA'.
*ls_line-connid = '0017'.
*ls_line-carrname = 'Add Data 3'.
*APPEND ls_line TO lt_tabl2.
*
*LOOP AT lt_tabl2 INTO ls_line.
*  WRITE: / ls_line-carrid, ls_line-connid, ls_line-carrname.
*ENDLOOP.

*CLEAR ls_line.
*READ TABLE lt_tabl2 INTO ls_line WITH KEY carrid = 'AA' connid = '0017'.
*WRITE:/ 'Standard table: ',
*      / ls_line-carrid, ls_line-carrname.

**********************************************************************

*DATA: lt_sort TYPE SORTED TABLE OF ty_line
*              WITH NON-UNIQUE KEY carrid connid.
*
*"데이터 추가
*DATA: ls_line TYPE ty_line.
*ls_line-carrid = 'ZZ'.
*ls_line-connid = '0017'.
*ls_line-carrname = 'First Data'.
*INSERT ls_line INTO TABLE lt_sort.
*
*ls_line-carrid = 'AA'.
*ls_line-connid = '0017'.
*ls_line-carrname = 'Second Data'.
*INSERT ls_line INTO TABLE lt_sort.
*
*READ TABLE lt_sort INTO ls_line INDEX 1. "1-based index
*
*IF sy-subrc = 0.
*  WRITE:/ 'Hashed 결과 : ',
*          ls_line-carrid, ls_line-connid, ls_line-carrname.
*ENDIF.

*
*LOOP AT lt_sort INTO ls_line.
*  WRITE: / ls_line.
*ENDLOOP.

**********************************************************************

*DATA: lt_hash TYPE HASHED TABLE OF ty_line
*              WITH UNIQUE KEY carrid connid.
*
*DATA ls_line TYPE ty_line.
*ls_line-carrid = 'AA'.
*ls_line-connid = '0017'.
*ls_line-carrname = 'Added Data'.
*INSERT ls_line INTO TABLE lt_hash.
*
*CLEAR ls_line.
*
**READ TABLE lt_hash INTO ls_line INDEX 1. " index로 접근할 수 없음 해시 테이블이니까!!
*
*READ TABLE lt_hash INTO ls_line
*  WITH KEY carrid = 'AA' connid = '0017'.
*
*IF sy-subrc = 0.
*  WRITE:/ 'Hashed 결과 : ',
*          ls_line-carrid, ls_line-connid, ls_line-carrname.
*ENDIF.

**********************************************************************

DATA: gt_flight TYPE TABLE OF sflight,
      gs_flight TYPE sflight.

SELECT *
  INTO TABLE gt_flight
  FROM sflight
  WHERE carrid = 'AA' AND connid = '0017'.

LOOP AT gt_flight INTO gs_flight.
  WRITE: / gs_flight-carrid, gs_flight-connid, gs_flight-fldate.
ENDLOOP.
