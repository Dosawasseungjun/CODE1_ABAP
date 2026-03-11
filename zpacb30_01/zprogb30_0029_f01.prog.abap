*&---------------------------------------------------------------------*
*& Include          ZPROGB30_0029_F01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Form set_options
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_options .
  so_fdt-sign = 'I'.
  so_fdt-option = 'BT'.
  so_fdt-low = sy-datum(4) && '0101'. "매년 첫째날
  so_fdt-high = sy-datum(4) && '1231'. "매년 마지막날
  APPEND so_fdt.
  CLEAR so_fdt.

  so_car-sign = 'I'.
  so_car-option = 'GT'.
  so_car-low = 'QF'.
  APPEND so_car.
  CLEAR so_car.

  so_car-sign = 'E'.
  so_car-option = 'EQ'.
  so_car-low = 'LH'.
  APPEND so_car.
  CLEAR so_car.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form get_data
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM get_data .
  DATA: BEGIN OF ls_custom,
      id TYPE s_customer,
      telephone TYPE s_phoneno,
    END OF ls_custom,
    lt_custom LIKE TABLE OF ls_custom.

  SELECT *
    FROM sbook
    INTO CORRESPONDING FIELDS OF TABLE gt_data
    WHERE carrid IN so_car
      AND connid IN so_con
      AND fldate IN so_fdt.

    IF sy-subrc <> 0.
      MESSAGE 'no data입니다~' TYPE 'E'.
    ELSE.
      SORT gt_data BY carrid connid fldate.
      SELECT id telephone
        FROM scustom
        INTO TABLE lt_custom
        FOR ALL ENTRIES IN gt_data
        WHERE id = gt_data-customid
          AND telephone NE space.

      LOOP AT gt_data INTO gs_data.
        IF gs_data-loccuram < 500.
          gs_data-excp_fld = '1'. "빨강
        ELSEIF gs_data-loccuram <= 800.
          gs_data-excp_fld = '2'. " 노랑
        ELSE.
          gs_data-excp_fld = '3'. "초록

          "excp_fld 초록일 때, 버튼도 표시하도록 함
          gs_cell_style-fieldname = 'DISPLAY_BOOKINGS'.
          gs_cell_style-style = cl_gui_alv_grid=>mc_style_button.
          APPEND gs_cell_style TO gs_data-it_cell_style.
          gs_data-display_bookings = 'Detail'. "버튼 텍스트
        ENDIF.

        IF gs_data-smoker = 'X'.
          gs_data-col_fld = 'C' && col_negative && '10'. "C610

          "smoker 필드에 대해 색상 처리
          ls_scol-fname = 'SMOKER'.
          ls_scol-color-col = '3'. "3번 색상을 선택하자
          ls_scol-color-int = '1'. "진하게
          ls_scol-color-inv = '1'. " 역으로 (글자 or 배경)
          APPEND ls_scol TO gs_data-lt_scol.
        ENDIF.

        "Cancelled icon 설정
        IF gs_data-cancelled = 'X'.
          gs_data-cancelled_icon = ICON_CANCEL.
        ENDIF.

        READ TABLE lt_custom INTO ls_custom WITH KEY id = gs_data-customid TRANSPORTING telephone.
        IF sy-subrc = 0.
          gs_data-phone = ls_custom-telephone.
        ENDIF.

*        gs_cell_style-fieldname = 'INVOICE'.
*        gs_cell_style-style = cl_gui_alv_grid=>mc_style_enabled.
*        INSERT gs_cell_style INTO TABLE gs_data-it_cell_style.

        MODIFY gt_data FROM gs_data TRANSPORTING excp_fld col_fld lt_scol cancelled_icon phone display_bookings it_cell_style.
        CLEAR: gs_data, ls_custom, gs_cell_style.
      ENDLOOP.
    ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form set_layout
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_layout USING pv_fname TYPE any
                      pv_value TYPE any. " default layout이 있으면 그게 우선순위라 적용이 안되는듯?
  gs_layout-(pv_fname)  = pv_value.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form set_sorter
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_sorter .
  IF gt_sorter IS INITIAL.
    gs_sorter-fieldname = 'ORDER_DATE'.
    gs_sorter-spos = 1. " 우선순위
    gs_sorter-up = 'X'.
*    gs_sorter-subtot = 'X'.
    APPEND gs_sorter TO gt_sorter.
    CLEAR gs_sorter.

    gs_sorter-fieldname = 'LOCCURAM'.
    gs_sorter-spos = 2.
    gs_sorter-down = 'X'. " 내림차순
    APPEND gs_sorter TO gt_sorter.
    CLEAR gs_sorter.
  ENDIF.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form SET_FILTER
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_filter .
  CLEAR: gt_filter, gs_filter.
  IF sdyn_conn-carrid IS NOT INITIAL.
    gs_filter-fieldname = 'CARRID'.
    gs_filter-sign = 'I'.
    gs_filter-option = 'EQ'.
    gs_filter-low = sdyn_conn-carrid.
    APPEND gs_filter TO gt_filter.
  ENDIF.

  IF sdyn_conn-connid IS NOT INITIAL.
    gs_filter-fieldname = 'CONNID'.
    gs_filter-sign = 'I'.
    gs_filter-option = 'EQ'.
    gs_filter-low = sdyn_conn-carrid.
    APPEND gs_filter TO gt_filter.
  ENDIF.

  "여기부터 select-options
  IF so_car2 IS NOT INITIAL.
    LOOP AT so_car2.
      gs_filter-fieldname = 'CARRID'.
      gs_filter-sign = so_car2-sign.
      gs_filter-option = so_car2-option.
      gs_filter-low = so_car2-low.
      gs_filter-high = so_car2-high.
      APPEND gs_filter TO gt_filter.
      CLEAR gs_filter.
    ENDLOOP.

  ENDIF.

  IF so_con2 IS NOT INITIAL.
    LOOP AT so_con2.
      gs_filter-fieldname = 'CONNID'.
      gs_filter-sign = so_con2-sign.
      gs_filter-option = so_con2-option.
      gs_filter-low = so_con2-low.
      gs_filter-high = so_con2-high.
      APPEND gs_filter TO gt_filter.
      CLEAR gs_filter.
    ENDLOOP.
  ENDIF.

  "만약 sorter도 화면 출력 이후에 변경하고자 한다면, =>set_sorter_criteria 사용
  CALL METHOD go_alv->set_filter_criteria
    EXPORTING
      it_filter = gt_filter
    EXCEPTIONS
      no_fieldcatalog_available = 1
      OTHERS                    = 2.

  IF sy-subrc <> 0.
    MESSAGE 'Filter 적용 중 에러 발생' TYPE 'E'.
  ENDIF.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form set_uifunc
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_uifunc .
  APPEND cl_gui_alv_grid=>mc_mb_sum TO gt_uifunc.
  APPEND cl_gui_alv_grid=>mc_fc_filter TO gt_uifunc.

*  APPEND cl_gui_alv_grid=>mc_fc_excl_all TO gt_uifunc. " 기본기능에 대해 안보이게 함
ENDFORM.
FORM set_fieldcat USING pv_type TYPE C
                        pv_fname TYPE ANY
                        pv_value TYPE ANY.
* PERFORM set_fieldcat USING:
*                    'S'  'FIELDNAME'  'CANCELLED_ICON',
*                    ' '  'ICON'       'X',
*                    'E'  'COLTEXT'    'Cancelled'.

FIELD-SYMBOLS <fs> TYPE ANY.

IF pv_type = 'S'. "Start
  CLEAR gs_fcat.
ENDIF.

" ASSIGN gs_fcat-(pv_fname) TO <fs>.
"<fs> = pv_value.
gs_fcat-(pv_fname) = pv_value.

IF pv_type = 'E'. "End
  APPEND gs_fcat TO gt_fcat.
ENDIF.

*  CLEAR gs_fcat.
*  gs_fcat-fieldname = 'CANCELLED_ICON'.
*  gs_fcat-icon = 'X'.
*  gs_fcat-coltext = 'Cancelled'.
*  APPEND gs_fcat TO gt_fcat.
*
*  CLEAR gs_fcat.
*  gs_fcat-fieldname = 'CANCELLED'.
*  gs_fcat-no_out = 'X'. "화면에서 숨김처리
*  APPEND gs_fcat TO gt_fcat.
*
*  CLEAR gs_fcat.
*  gs_fcat-fieldname = 'PASSFORM'.
*  gs_fcat-no_out = 'X'. "화면에서 숨김처리
*  APPEND gs_fcat TO gt_fcat.
*
*  CLEAR gs_fcat.
*  gs_fcat-fieldname = 'PASSBIRTH'.
*  gs_fcat-no_out = 'X'. "화면에서 숨김처리
*  APPEND gs_fcat TO gt_fcat.
*
*  CLEAR gs_fcat.
*  gs_fcat-fieldname = 'PHONE'.
*  gs_fcat-ref_field = 'TELEPHONE'."참조필드
*  gs_fcat-ref_table = 'SCUSTOM'."참조테이블
*  gs_fcat-col_pos = 4. "컬럼 위치
*  gs_fcat-hotspot = 'X'. "밑줄(링크) 적용
*  APPEND gs_fcat TO gt_fcat.
*
*  CLEAR gs_fcat.
*  gs_fcat-fieldname = 'SMOKER'.
*  gs_fcat-checkbox = 'X'. "체크박스로 표시
*  APPEND gs_fcat TO gt_fcat.
*
*  CLEAR gs_fcat.
*  gs_fcat-fieldname = 'INVOICE'.
*  gs_fcat-checkbox = 'X'. "체크박스로 표시
**  gs_fcat-edit = 'X'.
*  APPEND gs_fcat TO gt_fcat.
*
*  CLEAR gs_fcat.
*  gs_fcat-fieldname = 'CLASS'.
*  gs_fcat-emphasize = 'C510'. "컬럼 색상 지정
**  gs_fcat-edit = 'X'.
*  APPEND gs_fcat TO gt_fcat.
*
*  CLEAR gs_fcat.
*  gs_fcat-fieldname = 'LOCCURAM'.
**  gs_fcat-do_sum = 'X'. "합계 적용
*  APPEND gs_fcat TO gt_fcat.
*
*  CLEAR gs_fcat.
*  gs_fcat-fieldname = 'DISPLAY_BOOKINGS'.
*  gs_fcat-col_pos = 3.
*  gs_fcat-coltext = 'Display Detail'.
*  APPEND gs_fcat TO gt_fcat.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form set_edit_rows
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_edit_rows .
  DATA: lt_index_rows TYPE lvc_t_row,
        ls_index_row TYPE lvc_s_row.

  CALL METHOD go_alv->get_selected_rows
    IMPORTING
      et_index_rows = lt_index_rows
      .
  IF lt_index_rows IS INITIAL.
    MESSAGE '변경할 데이터를 선택하세요!' TYPE 'I'.
    EXIT.
  ENDIF.

  " 기존에 변경모드로 설정되어있던 셀드 초기화
  LOOP AT gt_data INTO gs_data WHERE it_cell_style IS NOT INITIAL." 루프문에 조건 걸기
    DELETE gs_data-it_cell_style WHERE fieldname = 'INVOICE'.
    MODIFY gt_data FROM gs_data TRANSPORTING it_cell_style.
  ENDLOOP.

  LOOP AT lt_index_rows INTO ls_index_row.
    CLEAR: gs_data, gs_cell_style.
    READ TABLE gt_data INTO gs_data INDEX ls_index_row-index.
    IF sy-subrc = 0.
      gs_cell_style-fieldname = 'INVOICE'.
      gs_cell_style-style = cl_gui_alv_grid=>mc_style_enabled.
      INSERT gs_cell_style INTO TABLE gs_data-it_cell_style.
      MODIFY gt_data FROM gs_data INDEX ls_index_row-index TRANSPORTING it_cell_style.
    ENDIF.
  ENDLOOP.

  " Edit 활성화
  CALL METHOD go_alv->set_ready_for_input
    EXPORTING
      i_ready_for_input = 1
      .

  " ALV Refresh
  CALL METHOD go_alv->refresh_table_display.

ENDFORM.
