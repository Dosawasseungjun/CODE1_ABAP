*&---------------------------------------------------------------------*
*& Report ZPROGB30_0005
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zprogb30_0005.

PARAMETERS: pa_cnt TYPE i.

"DO 문
*DO.
*  IF sy-index > pa_cnt.
*    EXIT.
*  ENDIF.
*  WRITE: / sy-index.
*ENDDO.

**********************************************************************
"DO n TIMES 문

*DO pa_cnt TIMES.
*  WRITE: / sy-index.
*ENDDO.

**********************************************************************
"WHILE문
*WHILE sy-index < pa_cnt.
*  WRITE: / sy-index.
*ENDWHILE.

**********************************************************************
"SELECT문
*DATA gv_carrid TYPE scarr-carrid.
*
*SELECT CARRID
*  INTO gv_carrid
*  FROM SCARR .
*  " WHERE carrid = 'AA'.
*    WRITE: / sy-dbcnt, gv_carrid.
*ENDSELECT.

**********************************************************************
"LOOP 문

DATA: gs_sflight TYPE BC400_S_FLIGHT,
      gt_sflight LIKE TABLE OF gs_sflight.

SELECT *
  FROM SFLIGHT
  INTO CORRESPONDING FIELDS OF TABLE @gt_sflight
  WHERE CARRID = 'AA'
    AND CONNID = '0017'.


IF sy-subrc = 0. "데이터 조회 성공
  LOOP AT gt_sflight INTO gs_sflight.
    WRITE: / sy-tabix,
             gs_sflight-carrid,
             gs_sflight-connid,
             gs_sflight-fldate.
  ENDLOOP.
ENDIF.
