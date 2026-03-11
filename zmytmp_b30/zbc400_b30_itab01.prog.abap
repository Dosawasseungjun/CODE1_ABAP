*&---------------------------------------------------------------------*
*& Report ZBC400_B30_ITAB01
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zbc400_b30_itab01.

* 기존 Global structure에다가 Customer component 추가하여
* Local Structure 생성

DATA: BEGIN OF gs_data.
        INCLUDE TYPE zsclb30_demo. "이걸 기준으로
DATA:   seatremain  TYPE int4,   "한 줄 추가한거임
        seatremain_b TYPE int4,
        seatremain_f TYPE int4,
      END OF gs_data.

DATA: gt_itab LIKE TABLE OF gs_data.

PARAMETERS: pa_car TYPE s_carr_id DEFAULT 'AA'.

SELECT-OPTIONS: so_con FOR gs_data-connid DEFAULT '17',
                so_dat FOR gs_data-fldate.

"기본 데이터 가져오기
SELECT *
  INTO CORRESPONDING FIELDS OF TABLE gt_itab
  FROM sflight
  WHERE carrid = pa_car AND connid IN so_con AND fldate IN so_dat.

IF sy-subrc <> 0 .
  MESSAGE 'data is not found' TYPE 'E'.
ENDIF.


" carrname 추가
DATA gv_name TYPE s_carrname.
SELECT SINGLE carrid carrname
  FROM scarr
  INTO CORRESPONDING FIELDS OF gs_data
  WHERE carrid = pa_car.

gv_name = gs_data-carrname.

LOOP AT gt_itab INTO gs_data.
  gs_data-carrname = gv_name.
  MODIFY gt_itab FROM gs_data TRANSPORTING carrname.
ENDLOOP.

" cityfrom, cityto 추가

DATA: gt_tmp LIKE gt_itab,
      gs_tmp LIKE gs_data.

SELECT carrid, connid, cityfrom, cityto
  FROM spfli
  INTO CORRESPONDING FIELDS OF TABLE @gt_tmp
  WHERE carrid = @pa_car AND connid IN @so_con.


LOOP AT gt_itab INTO gs_data.
  READ TABLE gt_tmp INTO gs_tmp WITH KEY carrid = gs_data-carrid connid = gs_data-connid.

  IF sy-subrc = 0.
    gs_data-cityfrom = gs_tmp-cityfrom.
    gs_data-cityto = gs_tmp-cityto.
    MODIFY gt_itab FROM gs_data TRANSPORTING cityfrom cityto.
  ENDIF.
ENDLOOP.

LOOP AT gt_itab INTO gs_data.
  gs_data-seatremain = gs_data-seatsmax - gs_data-seatsocc.
  gs_data-seatremain_b = gs_data-seatsmax_b - gs_data-seatsocc_b.
  gs_data-seatremain_f = gs_data-seatsmax_f - gs_data-seatsocc_f.

  MODIFY gt_itab FROM gs_data TRANSPORTING seatremain seatremain_b seatremain_f.
ENDLOOP.

cl_demo_output=>display( gt_itab ).
