*&---------------------------------------------------------------------*
*& Report ZPROGB30_0011
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zprogb30_0011.

" Glob data type을 사용하여 structure 변수 생성
*DATA : gs_data TYPE BC400_S_FLIGHT,
*       gs_data2 LIKE gs_data,
*       gs_flight TYPE ZSFLIGHT_B30,
*       gs_scarr TYPE ZSCARR_B30.
*
*gs_scarr-carrid = 'AA'.
*gs_scarr-carrname = 'Seungjun code'.
*gs_scarr-currcode = 'KRW'.
*gs_scarr-url = 'www.naver.com'.
*
*WRITE: / gs_scarr-carrid,
*       / gs_scarr-carrname,
*       / gs_scarr-currcode,
*       / gs_scarr-url.
*
*NEW-LINE.
*
*WRITE gs_scarr.

**********************************************************************

* Local type structure
*DATA : BEGIN OF gs_flight,
*         carrid   TYPE s_carr_id,
*         connid   TYPE s_conn_id,
*         fldate   TYPE s_date,
*         cityfrom TYPE S_FROm_CIT,
*         cityto   TYPE s_to_city,
*       END OF gs_flight.
*
**DATA: gs_flight TYPE ts_flight.
*
*gs_flight-carrid = 'AA'.
*gs_flight-connid = '1111'.
*
*WRITE gs_flight.

**********************************************************************
* DB Table을 가지고 변수 생성 시 Structure 타입의 변수가 됨.
* 구조체를 가지고 만든 것이기 때문
**********************************************************************

* global structure.에대가 custom component 추가하여 local structure 생성

*DATA: BEGIN OF gs_flight.
*  INCLUDE TYPE BC400_S_FLIGHT.
*  DATA: custom TYPE CHAR1,
*      END OF gs_flight.
*
*WRITE 'okok'.

**********************************************************************

"MOVE-CORRESPONDING 내가 원하는 키값에 해당하도록 대입
*DATA: gs_flight TYPE bc400_s_flight,
*      gs_flightinfo TYPE ts_flightinfo.
*
*MOVE-CORRESPONDING gs_flight TO gs_flightinfo.

**********************************************************************
DATA: gs_flight TYPE zsflight_b30.

gs_flight-carrid = 'AA'.
gs_flight-connid = '1111'.
gs_flight-fldate = '20251120'.
gs_flight-cityfrom = 'seoul'.
gs_flight-cityto = 'new york'.

WRITE gs_flight.
NEW-LINE.

DATA: gs_flightinfo TYPE bc400_s_flight.
MOVE-CORRESPONDING gs_flight TO gs_flightinfo.

WRITE: / gs_flightinfo-carrid,
       / gs_flightinfo-connid,
       / gs_flightinfo-fldate.
