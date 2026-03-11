*&---------------------------------------------------------------------*
*& Report ZPROGB30_CALL
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZPROGB30_CALL.

DATA: gt_sflight TYPE TABLE OF sflight,
      gs_sflight LIKE LINE OF gt_sflight,
      gs_bdcdata TYPE bdcdata,
      gt_bdcdata TYPE TABLE OF bdcdata,
      lt_bdc_message TYPE TABLE OF bdcmsgcoll.

PARAMETERS: pa_car TYPE s_carr_id MEMORY ID CAR1. " SAP Memory

SELECT-OPTIONS: so_con FOR gs_sflight-connid MEMORY ID CON1. " SAP Memory

SELECTION-SCREEN BEGIN OF BLOCK blk1 WITH FRAME.
  SELECTION-SCREEN BEGIN OF LINE.
    SELECTION-SCREEN COMMENT pos_low(20) TEXT-001 FOR FIELD pa_rad1. " o말고 텍스트 눌러도 체크되도록 함
    PARAMETERS: pa_rad1 RADIOBUTTON GROUP rad.
    SELECTION-SCREEN COMMENT pos_high(20) TEXT-002 FOR FIELD pa_rad2.
    PARAMETERS: pa_rad2 RADIOBUTTON GROUP rad DEFAULT 'X'.
  SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN END OF BLOCK blk1.

" ABAP 메모리 이용예제 - ABAP 메모리에 CARCON 이름으로 저장하기
*EXPORT
*  p1 FROM pa_car
*  s1 FROM so_con TO MEMORY ID 'CARCON'.

START-OF-SELECTION.

" 프로그램명으로 프로그램 호출하기
*SUBMIT ZPROGB30_CALLED VIA SELECTION-SCREEN AND RETURN
*  WITH pa_car = pa_car
*  WITH so_con IN so_con
  .

CASE 'X'.
  WHEN pa_rad1.
    LEAVE TO TRANSACTION 'ZTCODEB30_CALLED' AND SKIP FIRST SCREEN.
  WHEN pa_rad2.
        PERFORM set_bdcdata USING:
*   STARTID       FIELDNAME     FIELD VALUE
    'X'       'ZPROGB30_CALLED'    '1000',
    ' '       'BDC_CURSOR'         'SO_CON-HIGH',
    ' '       'BDC_OKCODE'         '=ONLI',
    ' '       'PA_CAR'            'AA',
    ' '       'SO_CON-LOW'        '17',
    ' '       'SO_CON-HIGH'       '64',
    'X'       'SAPMSSY0'           '0120',
    ' '       'BDC_OKCODE'         '=BACK',
    'X'       'ZPROGB30_CALLED'    '1000',
    ' '       'BDC_OKCODE'         '/EE',
    ' '       'BDC_CURSOR'         'PA_CAR'.

    CALL TRANSACTION 'ZTCODEB30_CALLED'
        USING gt_bdcdata
        MODE  'A' " A : 모든 화면 표시/진행중 수정, E : 오류화면만 표시, N : 백그라운드에서 비동기처리(눈에 안보임) , P : 오류 발생시 일시정지
        UPDATE 'S' " S : synchronization 동기 처리, A asynchronization
        MESSAGES INTO lt_bdc_message
        "AND SKIP FIRST SCREEN.
    .

    IF sy-subrc = 0.
      WRITE:/ '별다른 문제 없음'.
    ELSE.
      cl_demo_output=>display( lt_bdc_message ).
    ENDIF.
  WHEN OTHERS.
ENDCASE.

WRITE: 'CALL PROGRAM으로 돌아왔어요!'.

*ZPROGB30_CALLED 1000  X
*
*                BDC_CURSOR  SO_CON-HIGH
*                BDC_OKCODE  /00
*                PA_CAR  AA
*                SO_CON-LOW    17
*                SO_CON-HIGH    64
*ZPROGB30_CALLED 1000  X
*
*                BDC_CURSOR  SO_CON-HIGH
*                BDC_OKCODE  =ONLI
*                PA_CAR  AA
*                SO_CON-LOW    17
*                SO_CON-HIGH    64
*SAPMSSY0  0120  X
*
*                BDC_OKCODE  =BACK
*ZPROGB30_CALLED 1000  X
*
*                BDC_OKCODE  /EE
*                BDC_CURSOR  PA_CAR
*&---------------------------------------------------------------------*
*& Form set_bdcdata
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> P_
*&      --> P_
*&      --> P_
*&---------------------------------------------------------------------*
FORM set_bdcdata  USING    pv_dynbegin
                           pv_fname
                           pv_fval.
  CLEAR gs_bdcdata.
  IF pv_dynbegin EQ abap_true.
    gs_bdcdata-dynbegin = abap_true.
    gs_bdcdata-program = pv_fname.
    gs_bdcdata-dynpro = pv_fval.
    APPEND gs_bdcdata TO gt_bdcdata.
  ELSE.
    gs_bdcdata-fnam = pv_fname.
    gs_bdcdata-fval = pv_fval.
    APPEND gs_bdcdata TO gt_bdcdata.
  ENDIF.
ENDFORM.
