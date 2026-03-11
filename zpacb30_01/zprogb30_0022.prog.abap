*&---------------------------------------------------------------------*
*& Report ZPROGB30_0022
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZPROGB30_0022.

*[Event 관련 실습 문제]
*
*1. 로컬 패키지에 프로그램 생성
*2. 항공사코드 (CARRID)를 입력받도록함 (단일값) 만약 입력하지 않았다면
*   메인 프로세스가 진행되지 않도록 함
*3. 메인 프로세스에서는 ZGET_CONNECT## 이라는 Function Module을
*   사용하여 SPFLI 를 조회한 내역을 출력하도록 함
*
*(번외)
*FM의 Exporting Parameter 인 ET_CONNECT 를 받기 위해 변수 선언 할때
*TYPE TABLE OF BC400_S_CONNECTION 를 사용해서 itab 만들면 오류가 발생함
*BC400_T_CONNECTIONS 안에 있는 key 설정 등을 확인해서 똑같은 테이블 구조로 만들어야 함.
*TYPE TABLE OF BC400_S_CONNECTION 코드에 더 필요한 코드들을 추가해서, BC400_T_CONNECTIONS를 직접적으로 쓰지 않고도 오류가 나지않도록 변수 선언 해보세요
DATA: gt_itab TYPE STANDARD TABLE OF BC400_S_CONNECTION
      WITH NON-UNIQUE KEY CARRID CONNID.


* 아래는 수업때 같이 했던 소스
DATA: gt_flight TYPE TABLE OF SFLIGHT,
      gs_flight LIKE LINE OF gt_flight.

SELECT-OPTIONS: so_con FOR gs_flight-connid.
PARAMETERS: pa_car TYPE sflight-carrid,
            pa_chk TYPE CHAR01 AS CHECKBOX DEFAULT 'X'.

INITIALIZATION. "초기값 세팅
  pa_car = 'LH'.

  SO_CON-SIGN = 'I'.
  SO_CON-OPTION = 'EQ'.
  SO_CON-LOW = '0400'.
  SO_CON-HIGH = '0402'.
  APPEND so_con. "원래 APPEND SO_CON TO SO_CON 처럼
                 "TO~부분이 있어야 하지만, Select-options는
                 "Header Line 있는 itab 이므로 생략
  CLEAR SO_CON. "Header(Structure)만 클리어

  SO_CON-SIGN = 'E'.
  SO_CON-OPTION = 'EQ'.
  SO_CON-LOW = '0400'.
  APPEND SO_CON.
  CLEAR SO_CON.

AT SELECTION-SCREEN.
  IF pa_chk = 'X' AND PA_CAR IS INITIAL.
    MESSAGE 'carrid를 입력하세요~~~~' TYPE 'E'.
  ENDIF.

START-OF-SELECTION. "메인 프로그램 소스 시작
   SELECT *
     FROM SFLIGHT
     INTO CORRESPONDING FIELDS OF TABLE gt_flight
     WHERE CARRID = PA_CAR
       AND CONNID IN SO_CON.

   IF SY-SUBRC = 0.
     cl_demo_output=>display( gt_flight ).
   ENDIF.
