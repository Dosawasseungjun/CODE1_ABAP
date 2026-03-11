*&---------------------------------------------------------------------*
*& Report ZPROGB30_0041
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zprogb30_0041.

*TYPES: BEGIN OF ty_data,
*         id(20)   TYPE c,
*         name(20) TYPE c,
*       END OF ty_data,
*       ty_list TYPE STANDARD TABLE OF ty_data WITH DEFAULT KEY.
*
*DATA: gs_data TYPE ty_data,
*      gt_data TYPE TABLE OF ty_data.
*
*gt_data = VALUE #(
*    ( id = '001' name = 'KIM' )
*    ( id = '002' name = 'LEE' )
*    ( id = '003' name = 'PARK' )
*    ( id = '004' name = 'HAN' )
* ).
*
** append 처럼하기 위해 base를 이용
*DATA(gt_list) = VALUE ty_list(
*    BASE gt_data " 구조가 동일한 다른 변수
*    ( id = '005' name = 'MOON' )
*    ( id = '004' name = 'BABO' ) "이렇게 해도 그냥 추가됨
*).
*
**DATA(gs_data) = VALUE ty_list( id = '001' name = 'KIM' ).
*gs_data = VALUE #( id = '001' name = 'KIM' ).
*gs_data = VALUE #( BASE gs_data name = 'GILDOING' ).
*
*cl_demo_output=>display(
*  data    =  gt_list                " Text or Data
*  name    =  'Results'                " Name
*).

**********************************************************************
**REF
*DATA: BEGIN OF gs_data,
*  carrid TYPE s_carr_id,
*  connid TYPE s_conn_id,
*  fldate TYPE s_date,
*  carrname TYPE s_carrname,
*  END OF gs_data.
*
*DATA: ref_all TYPE REF TO DATA.
*
*gs_data = VALUE #(
*  carrid = 'AA' connid = '17' fldate = '20250101' carrname = 'merong'
*).
*
*"구문법
*GET REFERENCE OF gs_data INTO ref_all.
*"신문법
*ref_all = REF #( gs_data ).
*
*WRITE: ref_all->*. "역참조
*
*" 추가) 필드심볼 사용
*ASSIGN ref_all->* TO FIELD-SYMBOL(<fs>). "ref_all 메모리 주소를 동일하게 바라봄.
*WRITE: <fs>.

**********************************************************************
** CONV, EXACT
*TYPES ty_str TYPE C LENGTH 3. "100보다 짧아서 짤려서 나오게 됨
*DATA: lv_num TYPE I.
*lv_num = 100.
*
*" 유연한 변환
**DATA(lv_str) = CONV ty_str( lv_num ).
*
*" 엄격한 변환
*DATA(lv_str) = EXACT ty_str( lv_num ). "LENGTH가 2자리면 덤프 날 것임 : 데이터 소실(overflow)
*WRITE: lv_str, lv_num.

*DATA: gv_connid TYPE s_conn_id.
*gv_connid = 'ABCD'.
*WRITE: gv_connid. "0000 출력 (데이터 소실)
*
*ULINE.
*
*gv_connid = EXACT #('ABCD'). "덤프가 나버림(conversion error)
*gv_connid = EXACT #('1234'). "정상 동작
*WRITE: gv_connid.

**********************************************************************
" Corresponding
*DATA: BEGIN OF gs_data,
*        carrid   TYPE s_carr_id,
*        connid   TYPE s_conn_id,
*        fldate   TYPE s_date,
*        carrname TYPE s_carrname,
*      END OF gs_data.
*
*
*DATA: gs_carrier TYPE scarr,
*      gs_flight TYPE sflight.

*gs_data = VALUE #( carrid = 'AA' connid = '17' fldate = sy-datum carrname = 'seungjuneee~' ).
*
*gs_carrier = CORRESPONDING #( gs_data ).
*gs_flight = CORRESPONDING #( gs_data ).
*
*WRITE:/ gs_carrier-carrid, gs_carrier-carrname,
*      / gs_flight-carrid, gs_flight-connid, gs_flight-fldate.


*gs_carrier = VALUE #( carrid = 'AA' carrname = 'seungjuneee~' ).
*gs_flight = VALUE #( carrid = 'AA' connid = '17' fldate = sy-datum ).
*
*
*gs_data = CORRESPONDING #( gs_carrier ).
**gs_data = CORRESPONDING #( BASE ( gs_data ) gs_flight ).
*gs_data = CORRESPONDING #( BASE ( gs_data ) gs_flight EXCEPT carrid ). "carrid 빼고 나머지에 대해 적용
*
*WRITE:/ gs_data-carrid, gs_data-connid, gs_data-fldate, gs_data-carrname.

**********************************************************************

DATA: BEGIN OF ls_list,
        id(20)   TYPE c,
        name(20) TYPE c,
      END OF ls_list.

DATA: lt_list LIKE TABLE OF ls_list.
DATA: lv_score TYPE i VALUE 88,
      lv_vip   TYPE c VALUE 'X'.

" 점수에 따라 등급을 결정
DATA(lv_grade) = COND string(
  WHEN lv_score >= 90 THEN 'A'
  WHEN lv_score >= 80 THEN 'B'
  ELSE 'C'
).

lt_list = VALUE #(
  BASE lt_list
  ( id = '001' name = 'BASIC' )
  " COND
  ( COND #( WHEN lv_vip = 'X'
            THEN VALUE #( id = '101' name = 'VIP' )
            ELSE VALUE #( id = '002' name = 'BASIC' )
           )
  )
  "SWITCH
  ( SWITCH #( lv_vip
            WHEN 'X' THEN VALUE #( id = '201' name = 'VIP' )
            ELSE VALUE #( id = '003' name = 'BASIC' )
           )
  )
).

cl_demo_output=>display( lt_list ).
