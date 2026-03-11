*&---------------------------------------------------------------------*
*& Include MZB30EX_TOP                              - Module Pool      SAPMZB30EX
*&---------------------------------------------------------------------*
PROGRAM SAPMZB30EX.

TABLES: zallflightb30, zstrsflightb04, ZSTRSBOOKB04, ZSTRSCUSTOMB04, ZSTEDDATEB30.
TABLES: scarr, sbook, sflight, spfli, scustom.

DATA: ok_code TYPE sy-ucomm,
      gv_dynnr TYPE sy-dynnr,
      gv_rem TYPE I,
      gv_rem_b TYPE I,
      gv_rem_f TYPE I,
      btn_pretext TYPE string,
      visit_text TYPE string,
      gv_perc TYPE BC400_PERC,
      iconfield1 TYPE icons-text,
      icon_name TYPE string VALUE 'ICON_DUMMY'.

" 1. 구조체 타입 정의
TYPES: BEGIN OF ty_resv,
         bookid    TYPE zallflightb30-bookid,
         order_date TYPE zallflightb30-order_date,
         carrid  TYPE zallflightb30-carrid,
         connid   TYPE zallflightb30-connid,
         fldate TYPE zallflightb30-fldate,
         customid TYPE zallflightb30-customid,
         passname TYPE zallflightb30-customname,
         cancelled TYPE zallflightb30-cancelled,
         smoker TYPE zallflightb30-smoker,
         forcuram TYPE zallflightb30-forcuram,
         forcurkey TYPE zallflightb30-forcurkey,
         loccuram TYPE zallflightb30-loccuram,
         loccurkey TYPE zallflightb30-loccurkey,
       END OF ty_resv.

" 2. 정의한 타입을 사용하여 실제 변수(구조체) 생성
DATA: ls_resv TYPE ty_resv,
      lt_resv LIKE TABLE OF ls_resv.

" 지유누나꺼
TYPES: BEGIN OF ts_sflight,
         carrid        TYPE s_carr_id,
         connid        TYPE s_conn_id,
         cityfrom      TYPE s_from_cit,
         cityto        TYPE s_to_city,
         fldate        TYPE s_date,
         fltime        TYPE s_fltime,
         price         TYPE s_price,
         currency      TYPE s_currcode,
         seatsmax      TYPE i,
         seatsocc      TYPE i,
         seatsremain   TYPE i,
         seatsmax_b    TYPE i,
         seatsocc_b    TYPE i,
         seatsremain_b TYPE i,
         seatsmax_f    TYPE i,
         seatsocc_f    TYPE i,
         seatsremain_f TYPE i,
         rate          TYPE BC400_PERC,
       END OF ts_sflight.

DATA: gt_sbook   TYPE TABLE OF zstrsbookb04,
      gs_scustom TYPE zstrscustomb04,
      gv_odate TYPE DATS.

DATA: gt_flight TYPE TABLE OF ts_sflight,
      gs_flight type ts_sflight.

CONTROLS: my_tabstrip TYPE TABSTRIP.
