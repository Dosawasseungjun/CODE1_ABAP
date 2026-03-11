*&---------------------------------------------------------------------*
*& Report ZPROGB30_0019
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZPROGB30_0019.

DATA: gs_connect TYPE BC400_S_CONNECTION.
*DATA: gv_dt TYPE S_DATE.
*
*PARAMETERS: pa_car TYPE S_CARR_ID.
*
*SELECT-OPTIONS: so_con FOR gs_connect-connid,
*                so_fdt FOR gv_dt.
*
*SELECT SINGLE *
*  INTO CORRESPONDING FIELDS OF gs_connect
*  FROM SPFLI
*  WHERE CARRID = PA_CAR.
*
*WRITE:/ gs_connect-carrid, gs_connect-connid,
*        gs_connect-fltime.
**********************************************************************

*DATA: gt_flight TYPE TABLE OF sflight,
*      gs_flight LIKE LINE OF gt_flight.
*
*PARAMETERS: pa_car TYPE sflight-carrid.
*
*SELECT-OPTIONS: so_con FOR gs_flight-connid.
*
*SELECT *
*  INTO CORRESPONDING FIELDS OF TABLE gt_flight
*  FROM SFLIGHT
*  WHERE carrid = pa_car
*    AND connid IN so_con.
*
*IF sy-subrc = 0.
*  cl_demo_output=>display( gt_flight ).
*  ELSE.
*    MESSAGE 'Error' TYPE 'E'.
*ENDIF.
**********************************************************************
DATA: gt_data   TYPE TABLE OF sflight,
      gt_result TYPE TABLE OF sflight.

SELECT carrid
  FROM sflight
  INTO CORRESPONDING FIELDS OF TABLE gt_data
  WHERE carrid IN ('AA', 'AZ', 'LH').
  "carrid가 'AA','AZ','LH'에 포함되는 레코드만 조회

IF gt_data IS NOT INITIAL.
  SORT gt_data BY carrid. "carrid 오름차순 정렬
  "gt_data에 carrid가 중복된 레코드는 삭제
  "=> 중복 레코드가 존재하면, 자동 제거되지 않고 DB 요청이 들어감
  "=> 그만큼 속도가 늦어지는 것이기 때문에 SELECT 전에
  "=> 정렬 및 중복제거를 해주는 것이 좋다.
  DELETE ADJACENT DUPLICATES
    FROM gt_data COMPARING carrid.

  SELECT *
    FROM SFLIGHT
    INTO CORRESPONDING FIELDS OF TABLE gt_result
    FOR ALL ENTRIES IN gt_data
    WHERE carrid = gt_data-carrid.
      "AND connid = gt_data-connid. 여러필드 가능

    "주의! FOR ALL~ 로 사용하는 gt_data 가 비어있으면
    "테이블 전체를 조회하므로, 대량 데이터의 Table일 경우
    "시스템이 다운될 수 있음. 따라서 gt_data가 있는 경우를
    "체크해주는 것이 안전하다.

  IF sy-subrc = 0.
    cl_demo_output=>display( gt_result ).
  ENDIF.
ENDIF.
