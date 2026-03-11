*&---------------------------------------------------------------------*
*& Include MZB30EX_TOP                              - Module Pool      SAPMZB30EX
*&---------------------------------------------------------------------*
PROGRAM sapmzb30ex.

TABLES: zallflightb30, zstrsflightb04, zstrsbookb04, zstrscustomb04, zsteddateb30.
TABLES: scarr, sbook, sflight, spfli, scustom.
TABLES: ztscustom_cl204.

DATA: ok_code     TYPE sy-ucomm,
      gv_dynnr    TYPE sy-dynnr,
      gv_rem      TYPE i,
      gv_rem_b    TYPE i,
      gv_rem_f    TYPE i,
      btn_pretext TYPE string,
      visit_text  TYPE string,
      gv_perc     TYPE bc400_perc,
      iconfield1  TYPE icons-text,
      icon_name   TYPE string VALUE 'ICON_DUMMY'.

" 1. 구조체 타입 정의
TYPES: BEGIN OF ty_resv,
         bookid     TYPE zallflightb30-bookid,
         order_date TYPE zallflightb30-order_date,
         carrid     TYPE zallflightb30-carrid,
         connid     TYPE zallflightb30-connid,
         fldate     TYPE zallflightb30-fldate,
         customid   TYPE zallflightb30-customid,
         passname   TYPE zallflightb30-customname,
         cancelled  TYPE zallflightb30-cancelled,
         smoker     TYPE zallflightb30-smoker,
         forcuram   TYPE zallflightb30-forcuram,
         forcurkey  TYPE zallflightb30-forcurkey,
         loccuram   TYPE zallflightb30-loccuram,
         loccurkey  TYPE zallflightb30-loccurkey,
       END OF ty_resv.

" 2. 정의한 타입을 사용하여 실제 변수(구조체) 생성
DATA: ls_resv TYPE ty_resv,
      lt_resv LIKE TABLE OF ls_resv.

DATA:
*      gt_sbook   TYPE TABLE OF zstrsbookb04,
*      gs_scustom TYPE zstrscustomb04,
      gv_odate TYPE dats.
**********************************************************************
**********************************************************************
" 지유누나꺼~
TYPES: BEGIN OF ts_sflight,
         carrid        TYPE s_carr_id,
         connid        TYPE s_conn_id,
         cityfrom      TYPE s_from_cit,
         cityto        TYPE s_to_city,
         fldate        TYPE s_date,
         paymentsum    TYPE i,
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
         rate          TYPE bc400_perc,
         rate_disp     TYPE string,
         col_fld       TYPE char4,
         excp_fld      TYPE char1,
       END OF ts_sflight.

DATA: gt_flight TYPE TABLE OF ts_sflight,
      gs_flight TYPE ts_sflight.

CONTROLS: my_tabstrip TYPE TABSTRIP.

* 고객 정보 AVL 변수
DATA: go_cont_custom    TYPE REF TO cl_gui_custom_container,
      go_docking_custom TYPE REF TO cl_gui_docking_container,
      go_alv_custom     TYPE REF TO cl_gui_alv_grid.

DATA: BEGIN OF gs_scustom.
        INCLUDE TYPE ztscustom_cl204.
DATA:   reserve_history TYPE c LENGTH 10,
        it_cell_style   TYPE lvc_t_styl,
        dormancy        TYPE c LENGTH 10,
      END OF gs_scustom.

DATA: gt_scustom LIKE TABLE OF gs_scustom,
      gt_sbook   TYPE TABLE OF ztsbook_cl204,
      gs_sbook   LIKE LINE OF gt_sbook.

* ALV 관련 변수
DATA: gt_fcat_custom       TYPE lvc_t_fcat,
      gs_fcat_custom       TYPE lvc_s_fcat,
      gs_cell_style_custom TYPE lvc_s_styl,
      gs_layout_custom     TYPE lvc_s_layo.

**********************************************************************
* 예약이력 정보 AVL 변수(SBOOK)
DATA: go_cont_sbook TYPE REF TO cl_gui_custom_container,
      go_alv_sbook  TYPE REF TO cl_gui_alv_grid.

*DATA: BEGIN OF gs_sbook.
*        INCLUDE TYPE ztsbook_cl204.
*DATA: END OF gs_scustom.


* ALV 관련 변수
DATA: gt_fcat_sbook    TYPE lvc_t_fcat,
      gs_fcat_sbook    TYPE lvc_s_fcat,
*      gs_cell_style TYPE lvc_s_styl,
      gs_layout_sbook  TYPE lvc_s_layo,
      gt_filter_custom TYPE lvc_t_filt,
      gs_filter_custom TYPE lvc_s_filt.

**********************************************************************
**********************************************************************

"나 + 지영누나 부분~
DATA: go_cont_book       TYPE REF TO cl_gui_custom_container,
      go_alv_book        TYPE REF TO cl_gui_alv_grid,
      gs_layout_book     TYPE lvc_s_layo,
      gs_fcat_book       TYPE lvc_s_fcat,
      gt_fcat_book       TYPE lvc_t_fcat,
      gs_cell_style_book TYPE lvc_s_styl,
      gs_seatocc_total   TYPE i.

DATA BEGIN OF gs_book_data.
INCLUDE TYPE ty_resv.
DATA: lt_scol TYPE lvc_t_scol,
      END OF gs_book_data.

DATA: gt_book_data LIKE TABLE OF gs_book_data.

**********************************************************************
**********************************************************************

"은지님 부분~

DATA: BEGIN OF ts_sflight_l.
        INCLUDE TYPE ztsflight_cl204.
DATA:  cityfrom TYPE s_from_cit,
        cityto   TYPE s_to_city,
      END OF ts_sflight_l.

DATA: gt_sflight_l LIKE TABLE OF ts_sflight_l,
      gs_sflight_l LIKE ts_sflight_l,
      gt_sflight_r TYPE TABLE OF ts_sflight,
      gs_sflight_r TYPE ts_sflight.


DATA: gt_fcat_sflight_l TYPE lvc_t_fcat,
      gs_fcat_sflight_l TYPE lvc_s_fcat,
      gt_fcat_sflight_r TYPE lvc_t_fcat,
      gs_fcat_sflight_r TYPE lvc_s_fcat.

DATA: gs_layo_sflight    TYPE lvc_s_layo,

      go_docking_flight  TYPE REF TO cl_gui_docking_container,
      go_splitter_flight TYPE REF TO cl_gui_splitter_container,
      go_cont_flight_l   TYPE REF TO cl_gui_container,      "왼쪽 컨테이너
      go_cont_flight_r   TYPE REF TO cl_gui_container,      "오른쪽 컨테이너
      go_alv_flight_l    TYPE REF TO cl_gui_alv_grid,        "왼쪽 grid
      go_alv_flight_r    TYPE REF TO cl_gui_alv_grid.        "오른쪽 grid

" 창균이형 추가 변수
DATA: qt_resv TYPE TABLE OF ztscustom_cl204.
DATA: qs_resv LIKE LINE OF qt_resv.
