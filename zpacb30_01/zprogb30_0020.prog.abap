*&---------------------------------------------------------------------*
*& Report ZPROGB30_0020
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZPROGB30_0020.

*DATA: gs_sflight TYPE sflight,
*      gt_sflight TYPE TABLE OF sflight.
*
** Key 값으로 정렬
*SELECT *
*  INTO CORRESPONDING FIELDS OF TABLE gt_sflight
*  FROM SFLIGHT
**  ORDER BY PRIMARY KEY.
**  ORDER BY carrid DESCENDING connid ASCENDING.
*  ORDER BY SEATSMAX DESCENDING.
*
*IF sy-subrc = 0.
*  cl_demo_output=>display( gt_sflight ).
**  LOOP AT gt_sflight INTO gs_sflight.
**    WRITE:/ gs_sflight-carrid,
**            gs_sflight-connid,
**            gs_sflight-fldate.
**  ENDLOOP.
*ENDIF.
**********************************************************************
* 중복제거(DISTINCT) + 정렬
*DATA: gs_sflight TYPE sflight,
*      gt_sflight TYPE TABLE OF sflight.
*
*SELECT DISTINCT CARRID CONNID
*  INTO CORRESPONDING FIELDS OF TABLE gt_sflight
*  FROM SFLIGHT
*  ORDER BY CARRID CONNID.
*
*IF sy-subrc = 0.
*  LOOP AT gt_sflight INTO gs_sflight.
*    WRITE:/ gs_sflight-carrid,
*            gs_sflight-connid.
*  ENDLOOP.
*ENDIF.
**********************************************************************
* MIN, MAX, SUM, AVG, COUNT 에 대한 내용
* 만약 COUNT( DISTINCT 필드명 ) 입력 시
* 중복이 제거된 필드의 갯수를 얻을 수 있다.
*DATA: BEGIN OF gs_data,
*    MIN TYPE sflight-seatsocc,
*    MAX TYPE sflight-seatsocc,
*    SUM TYPE sflight-seatsocc,
*    AVG TYPE F,
*    CNT TYPE I,
*  END OF gs_data.
*DATA: gv_cnt TYPE I.
*
*SELECT MIN( SEATSOCC ) MAX( SEATSOCC )
*       SUM( SEATSOCC ) AVG( SEATSOCC )
*       COUNT( * )
*  FROM SFLIGHT
*  INTO gs_data
*  WHERE carrid = 'LH'
*    AND connid = '0400'.
*
*SELECT COUNT( DISTINCT connid )
*  FROM SFLIGHT
*  INTO gv_cnt
*  WHERE carrid = 'AA'.
*
*WRITE: 'gv_cnt', gv_cnt.


DATA: BEGIN OF gs_data,
        connid TYPE sflight-connid,
        minvar TYPE sflight-seatsocc,
        maxvar TYPE sflight-seatsocc,
        sumvar TYPE sflight-seatsocc,
        avgvar TYPE P LENGTH 3 DECIMALS 2,
      END OF gs_data.
DATA: gt_data LIKE TABLE OF gs_data.

SELECT CONNID MIN( seatsocc ) MAX( seatsocc ) SUM( seatsocc ) AVG( seatsocc )
  FROM SFLIGHT
  INTO TABLE gt_data
  WHERE carrid = 'LH'  "carrid가 LH인 것만 조회해라
  GROUP BY connid      "그중, connid로 그룹화 해라
  HAVING SUM( seatsocc ) >= '3000'.
  "그룹화된 결과 데이터 중에, SUM( seatsocc )필드 값이
  " 3000 이상인 데이터만 조회해라

IF sy-subrc = 0.
  cl_demo_output=>display( gt_data ).
ENDIF.
