*&---------------------------------------------------------------------*
*& Report ZPROGB30_0038
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zprogb30_0038.


*FIELD-SYMBOLS <fs>.
*FIELD-SYMBOLS: <fs_all>    TYPE any,
*               <fs_data>   TYPE simple,
*               <fs_flight> TYPE sflight,
*               <fs_tab>    TYPE ANY TABLE.
*
*" Assign 특정 변수와 연결하기 - 변수의 메모리 주소를 바라보게 됨
*DATA: lv_text(10) TYPE c VALUE 'Hello'.
*
*ASSIGN lv_text TO <fs>.
*IF <fs> IS ASSIGNED.
*  <fs> = 'Symbols~'.
*ENDIF.
*WRITE: <fs>.

**********************************************************************
*
*FIELD-SYMBOLS <gs_flight> TYPE sflight.
*DATA: gt_flight TYPE TABLE OF sflight,
*      gs_flight LIKE LINE OF gt_flight.
*
*SELECT mandt carrid connid fldate
*  FROM sflight
*  INTO TABLE gt_flight
*  WHERE carrid EQ 'AA' AND connid EQ '17'.
*
*LOOP AT gt_flight ASSIGNING <gs_flight>.
*  <gs_flight>-connid = '20'.
*  WRITE:/ <gs_flight>-mandt, <gs_flight>-carrid, <gs_flight>-connid, <gs_flight>-fldate.
*ENDLOOP.
*
*LOOP AT gt_flight INTO gs_flight.
*  WRITE:/ gs_flight-mandt, gs_flight-carrid, gs_flight-connid, gs_flight-fldate.
*ENDLOOP.
*
**바로 필드 심볼 만들어서 사용
*LOOP AT gt_flight ASSIGNING FIELD-SYMBOL(<wa_fs>).
*  <wa_fs>-connid = '21'.
*  WRITE: / <wa_fs>-connid.
*ENDLOOP.

**********************************************************************

*TYPES: BEGIN OF ty_date,
*  year TYPE N LENGTH 4,
*  month TYPE N LENGTH 2,
*  day TYPE N LENGTH 2,
*  END OF ty_date.
*
*FIELD-SYMBOLS <fs> TYPE ty_date.
*DATA: gv_date TYPE D.
*gv_date = sy-datum.
*
*ASSIGN gv_date TO <fs> CASTING.
*<fs>-year = 2023.
*
*WRITE: / '시스템 날짜: ', sy-datum,
*       / 'gs_date : ', gv_date,
*       / '<fs> : ', <fs>.
*
*TYPES: BEGIN OF ty_user,
*    id(5) TYPE c,
*  name(10) TYPE c,
*  END OF ty_user.
*DATA: gv_name(20) TYPE C VALUE 'Han  Seung Jun'.
*FIELD-SYMBOLS <fs_user> TYPE any.
*
*ASSIGN gv_name TO <fs_user> CASTING TYPE ty_user.
*
*WRITE:/ gv_name,
*      / <fs_user>.

**********************************************************************

FIELD-SYMBOLS <fs> TYPE SIMPLE.

SELECT SINGLE *
  FROM spfli
  INTO @DATA(gs_spfli)
  WHERE carrid = 'AA'
    AND connid = '17'.


DO.
  "gs_spfli structure의 각 component 위치를 sy-index로 접근해서 필드 심볼과 연결함
  ASSIGN COMPONENT sy-index OF STRUCTURE gs_spfli TO <fs>.
*  IF sy-subrc <> 0.
*    EXIT.
*  ELSE.
*    WRITE:/ sy-index, <fs>.
*  ENDIF.
  IF <fs> IS NOT ASSIGNED.
    EXIT.
  ELSE.
    WRITE:/ sy-index, <fs>.
  ENDIF.
  UNASSIGN: <fs>.
ENDDO.
