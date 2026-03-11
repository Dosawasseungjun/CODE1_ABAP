*&---------------------------------------------------------------------*
*& Include          YPROGB30_0015_F01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Form get_data
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM get_data .
  SELECT *
    FROM spfli AS a INNER JOIN scarr AS b
          ON a~carrid = b~carrid
    WHERE ( @pa_car IS INITIAL OR a~carrid = @pa_car )
          AND a~connid IN @so_con
    INTO CORRESPONDING FIELDS OF TABLE @gt_data.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form set_layout
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_layout .
  gs_layout-grid_title = 'scarr 와 spfli'.
  gs_layout-zebra = 'X'.
  gs_layout-cwidth_opt = 'X'.
  gs_layout-sel_mode = 'A'.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form set_fieldcat
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_fieldcat .
  CLEAR gs_fcat.
  gs_fcat-fieldname = 'CARRNAME'.
  gs_fcat-ref_field = 'CARRNAME'.
  gs_fcat-ref_table = 'SCARR'.
  gs_fcat-col_pos = 2.
  gs_fcat-coltext = 'CARRNAME'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'CARRID'.
  gs_fcat-hotspot = 'X'.
  gs_fcat-coltext = 'CARRID'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'CONNID'.
  gs_fcat-coltext = 'CONNID'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'CITYFROM'.
  gs_fcat-coltext = 'CITYFROM'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'CITYTO'.
  gs_fcat-coltext = 'CITYTO'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'AIRPFROM'.
  gs_fcat-coltext = 'AIRPFROM'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'AIRPTO'.
  gs_fcat-coltext = 'AIRPTO'.
  APPEND gs_fcat TO gt_fcat.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form get_total_percent
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM get_total_percent .
DATA: lv_occ TYPE I,
      lv_max TYPE I,
      lv_result TYPE p LENGTH 8 DECIMALS 2.

LOOP AT gt_flight INTO gs_flight.
  lv_occ = lv_occ + gs_flight-seatsocc.
  lv_max = lv_max + gs_flight-seatsmax.
ENDLOOP.

lv_result = lv_occ * 100 / lv_max.
MESSAGE `전체 점유율은 ` && lv_result && `% 입니다` TYPE 'I'.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form get_marked_percent
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM get_marked_percent .
  DATA: lt_select_data TYPE lvc_t_row,
        ls_select_data TYPE lvc_s_row.
  DATA: lv_occ TYPE I,
        lv_max TYPE I,
        lv_res TYPE P LENGTH 8 DECIMALS 2.
  CALL METHOD go_alv2->get_selected_rows
    IMPORTING
      et_index_rows = lt_select_data
      .

  IF lt_select_data IS NOT INITIAL.
    LOOP AT lt_select_data INTO ls_select_data.
      READ TABLE gt_flight INTO gs_flight INDEX ls_select_data-index.

      IF sy-subrc = 0.
        lv_occ = lv_occ + gs_flight-seatsocc.
        lv_max = lv_max + gs_flight-seatsmax.
      ENDIF.
    ENDLOOP.

    lv_res = lv_occ * 100 / lv_max.
    MESSAGE `전체 점유율은 ` && lv_res && `% 입니다` TYPE 'I'.
  ELSE.
    MESSAGE '행을 하나라도 선택해주세요' TYPE 'E'.
  ENDIF.

ENDFORM.
