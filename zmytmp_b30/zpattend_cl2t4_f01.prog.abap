*&---------------------------------------------------------------------*
*& Include          ZPATTEND_CL2T4_F01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Form refresh_alv
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> ALV
*&---------------------------------------------------------------------*
FORM refresh_alv  USING    p_alv TYPE REF TO cl_gui_alv_grid.
  DATA: ls_stable TYPE lvc_s_stbl.
  ls_stable-row = 'X'.
  ls_stable-col = 'X'.
  CALL METHOD p_alv->refresh_table_display
    EXPORTING
      is_stable = ls_stable
    EXCEPTIONS
      finished  = 1
      OTHERS    = 2.
  IF sy-subrc <> 0.
    MESSAGE e003(zmc_cl2t4).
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
FORM set_layout .
  gs_layout-grid_title = '출결 조회'.
  gs_layout-zebra = 'X'.
  gs_layout-cwidth_opt = 'A'.
  gs_layout-sel_mode = 'B'.

  gs_layout-stylefname = 'IT_CELL_STYLE'.

  gs_layout-ctab_fname = 'LT_SCOL'.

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
    CLEAR gs_sorter.
    gs_sorter-fieldname = 'ATTEND_DATE'.
    gs_sorter-spos = 1.
    gs_sorter-down = 'X'.
    APPEND gs_sorter TO gt_sorter.

    CLEAR gs_sorter.
    gs_sorter-fieldname = 'SSN_ID'.
    gs_sorter-spos = 2.
    gs_sorter-up = 'X'.
    APPEND gs_sorter TO gt_sorter.

    CLEAR gs_sorter.
    gs_sorter-fieldname = 'CLS_NAME'.
    gs_sorter-spos = 3.
    gs_sorter-up = 'X'.
    APPEND gs_sorter TO gt_sorter.

    CLEAR gs_sorter.
    gs_sorter-fieldname = 'USER_ID'.
    gs_sorter-spos = 4.
    gs_sorter-up = 'X'.
    APPEND gs_sorter TO gt_sorter.
  ENDIF.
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
  gs_fcat-fieldname = 'ATTEND_ID'.
  gs_fcat-coltext = '출석번호'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'USER_ID'.
  gs_fcat-coltext = '학번'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'USER_NAME'.
  gs_fcat-coltext = '성명'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'CRS_NAME'.
  gs_fcat-coltext = '과정명'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'SSN_ID'.
  gs_fcat-coltext = '회차'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'CLS_NAME'.
  gs_fcat-coltext = '반'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'ATTEND_DATE'.
  gs_fcat-coltext = '출석일'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'ATTEND_STATUS'.
  gs_fcat-coltext = '출결여부 기호'.
  gs_fcat-no_out = 'X'.
  gs_fcat-ref_table = 'ZTATTEND_CL2T4'.
  gs_fcat-ref_field = 'ATTEND_STATUS'.
  gs_fcat-checktable = '!'.

  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'ATTEND_STAT_TXT'.
  gs_fcat-coltext = '출결여부'.
  gs_fcat-drdn_hndl = '1'. " 드롭다운 핸들 번호 지정 (1번)
  APPEND gs_fcat TO gt_fcat.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form set_filter
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_filter .
  CLEAR: gt_filter, gs_filter.

  "학번 필터
  IF pa_uid IS NOT INITIAL.
    CLEAR gs_filter.
    gs_filter-fieldname = 'USER_ID'.
    gs_filter-sign = 'I'.
    gs_filter-option = 'EQ'.
    gs_filter-low = pa_uid.
    APPEND gs_filter TO gt_filter.
  ENDIF.

  "이름 필터
  IF pa_name IS NOT INITIAL.
    CLEAR gs_filter.
    gs_filter-fieldname = 'USER_NAME'.
    gs_filter-sign = 'I'.
    gs_filter-option = 'CP'.
    gs_filter-low = '*' && pa_name && '*'.
    APPEND gs_filter TO gt_filter.
  ENDIF.


  " 출결 여부 필터
  IF pa_stat IS NOT INITIAL.
    CLEAR gs_filter.
    gs_filter-fieldname = 'ATTEND_STATUS'.
    gs_filter-sign = 'I'.
    gs_filter-option = 'EQ'.
    gs_filter-low = pa_stat.
    APPEND gs_filter TO gt_filter.
  ENDIF.

  "과정명 필터
  IF so_crs IS NOT INITIAL.
    LOOP AT so_crs.
      CLEAR gs_filter.
      gs_filter-fieldname = 'CRS_NAME'.
      gs_filter-sign = so_crs-sign.
      gs_filter-option = so_crs-option.
      gs_filter-low = so_crs-low.
      gs_filter-high = so_crs-high.
      APPEND gs_filter TO gt_filter.
    ENDLOOP.
  ENDIF.

  "기수 필터
  IF so_ssn IS NOT INITIAL.
    LOOP AT so_ssn.
      CLEAR gs_filter.
      gs_filter-fieldname = 'SSN_ID'.
      gs_filter-sign = so_ssn-sign.
      gs_filter-option = so_ssn-option.
      gs_filter-low = so_ssn-low.
      gs_filter-high = so_ssn-high.
      APPEND gs_filter TO gt_filter.
    ENDLOOP.
  ENDIF.

  "반 필터
  IF so_cls IS NOT INITIAL.
    LOOP AT so_cls.
      CLEAR gs_filter.
      gs_filter-fieldname = 'CLS_NAME'.
      gs_filter-sign = so_cls-sign.
      gs_filter-option = so_cls-option.
      gs_filter-low = so_cls-low.
      gs_filter-high = so_cls-high.
      APPEND gs_filter TO gt_filter.
    ENDLOOP.
  ENDIF.

  "출결 기간 필터
  IF so_fdt IS NOT INITIAL.
    LOOP AT so_fdt.
      CLEAR gs_filter.
      gs_filter-fieldname = 'ATTEND_DATE'.
      gs_filter-sign = so_fdt-sign.
      gs_filter-option = so_fdt-option.
      gs_filter-low = so_fdt-low.
      gs_filter-high = so_fdt-high.
      APPEND gs_filter TO gt_filter.
    ENDLOOP.
  ENDIF.

  "필터 적용
  CALL METHOD go_alv->set_filter_criteria
    EXPORTING
      it_filter                 = gt_filter
    EXCEPTIONS
      no_fieldcatalog_available = 1
      OTHERS                    = 2.

  IF sy-subrc <> 0.
    MESSAGE e004(zmc_cl2t4).
  ELSE.
    gv_edit_mode = ' '.
  ENDIF.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form get_attend_data
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM get_attend_data .
  SELECT a~attend_id a~user_id a~user_name b~crs_name b~ssn_id b~cls_name a~attend_date a~attend_status
    INTO CORRESPONDING FIELDS OF TABLE gt_att_data
    FROM zvattinfo_cl2t4 AS a INNER JOIN zvclsinfo_cl2t4 AS b
      ON a~cls_id = b~cls_id
    ORDER BY a~attend_date DESCENDING
             a~cls_id .

  IF sy-subrc = 0.
    DATA: lt_domain_values TYPE TABLE OF dd07v,
          ls_domain_values LIKE LINE OF lt_domain_values.
    CALL FUNCTION 'GET_DOMAIN_VALUES'
      EXPORTING
        domname         = 'ZDEASTAT_CL2T4'
      TABLES
        values_tab      = lt_domain_values
      EXCEPTIONS
        no_values_found = 1
        OTHERS          = 2.
    IF sy-subrc <> 0.
      MESSAGE e017(zmc_cl2t4).
    ENDIF.

    LOOP AT gt_att_data INTO gs_att_data.
      LOOP AT lt_domain_values INTO ls_domain_values.
        IF gs_att_data-attend_status = ls_domain_values-domvalue_l.
          gs_att_data-attend_stat_txt = |{ ls_domain_values-domvalue_l }: { ls_domain_values-ddtext }|.
        ENDIF.
      ENDLOOP.

      IF gs_att_data-attend_status = 'L'.
        ls_scol-fname = 'ATTEND_STAT_TXT'.
        ls_scol-color-col = '3'.
        ls_scol-color-int = '1'.
      ELSEIF gs_att_data-attend_status = 'B'.
        ls_scol-fname = 'ATTEND_STAT_TXT'.
        ls_scol-color-col = '7'.
        ls_scol-color-int = '0'.
      ELSEIF gs_att_data-attend_status = 'N'.
        ls_scol-fname = 'ATTEND_STAT_TXT'.
        ls_scol-color-col = '6'.
        ls_scol-color-int = '1'.
      ELSEIF gs_att_data-attend_status = 'P'.
        ls_scol-fname = 'ATTEND_STAT_TXT'.
        ls_scol-color-col = '1'.
        ls_scol-color-int = '0'.
      ELSE.
        CLEAR ls_scol.
      ENDIF.
      APPEND ls_scol TO gs_att_data-lt_scol.
      MODIFY gt_att_data FROM gs_att_data.
    ENDLOOP.
  ENDIF.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form set_edit_row
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_edit_row .
  LOOP AT gt_att_data INTO gs_att_data.
    " 기존 스타일 제거 (중복 방지)
    DELETE gs_att_data-it_cell_style WHERE fieldname = 'ATTEND_STAT_TXT'.

    " 전체 행의 해당 필드를 활성화(Enabled)
    gs_cell_style-fieldname = 'ATTEND_STAT_TXT'.
    gs_cell_style-style     = cl_gui_alv_grid=>mc_style_enabled.
    INSERT gs_cell_style INTO TABLE gs_att_data-it_cell_style.

    MODIFY gt_att_data FROM gs_att_data.
  ENDLOOP.

  " ALV 자체를 입력 가능 상태로
  go_alv->set_ready_for_input( i_ready_for_input = 1 ).
ENDFORM.
*&---------------------------------------------------------------------*
*& Form set_drop_down
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_drop_down.
  DATA: lt_dropdown TYPE lvc_t_drop,
        ls_dropdown TYPE lvc_s_drop.
  DATA: lt_domain_values TYPE TABLE OF dd07v,
        ls_domain_values LIKE LINE OF lt_domain_values.

  " 1. 도메인 값 조회
  CALL FUNCTION 'GET_DOMAIN_VALUES'
    EXPORTING
      domname         = 'ZDEASTAT_CL2T4'
    TABLES
      values_tab      = lt_domain_values
    EXCEPTIONS
      no_values_found = 1
      OTHERS          = 2.

  IF sy-subrc = 0.
    LOOP AT lt_domain_values INTO ls_domain_values.
      ls_dropdown-handle = '1'.
      " VALUE 필드에 '값: 설명' 형태로 합쳐서 넣습니다.
      ls_dropdown-value  = |{ ls_domain_values-domvalue_l }: { ls_domain_values-ddtext }|.
      APPEND ls_dropdown TO lt_dropdown.
    ENDLOOP.
  ENDIF.

  " 2. ALV에 전달
  go_alv->set_drop_down_table( it_drop_down = lt_dropdown ).
ENDFORM.
*&---------------------------------------------------------------------*
*& Form set_layout_rd
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_layout_rd .
  gs_layout_rd-zebra = 'X'.
  gs_layout_rd-cwidth_opt = 'B'.
  gs_layout_rd-no_toolbar = 'X'.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form set_fieldcat_rd
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_fieldcat_rd .
  CLEAR gs_fcat_rd.
  gs_fcat_rd-fieldname = 'ROUND'.
  gs_fcat_rd-coltext = '단위기간'.
  APPEND gs_fcat_rd TO gt_fcat_rd.

  CLEAR gs_fcat_rd.
  gs_fcat_rd-fieldname = 'START_DATE'.
  gs_fcat_rd-coltext = '시작일'.
  APPEND gs_fcat_rd TO gt_fcat_rd.

  CLEAR gs_fcat_rd.
  gs_fcat_rd-fieldname = 'END_DATE'.
  gs_fcat_rd-coltext = '종료일'.
  APPEND gs_fcat_rd TO gt_fcat_rd.

  CLEAR gs_fcat_rd.
  gs_fcat_rd-fieldname = 'TOTAL_SUB'.
  gs_fcat_rd-coltext = '수령 총액'.
  gs_fcat_rd-currency = 'KRW'.
  APPEND gs_fcat_rd TO gt_fcat_rd.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form get_round_data
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM get_round_data .
  SELECT *
    FROM ztsubsinfo_cl2t4
    INTO TABLE gt_round_data.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form get_subsidy_table
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM get_subsidy_table .
  LOOP AT gt_round_data INTO gs_round_data.
    DATA: diff_date       TYPE i,
          cnt_date        TYPE i,
          att_rate        TYPE bc400_perc,
          total_subsidy   LIKE gs_round_data-total_sub,
          subsidy_display TYPE string.

    DATA: lv_temp_date TYPE d,
          lv_day_of_wk TYPE c.

    SELECT COUNT(*)
      FROM ztattend_cl2t4
      INTO diff_date
      WHERE attend_date BETWEEN gs_round_data-start_date AND gs_round_data-end_date
        AND user_id = gs_selected-user_id.

    SELECT COUNT(*)
        FROM ztattend_cl2t4
        INTO cnt_date
        WHERE attend_date BETWEEN gs_round_data-start_date AND gs_round_data-end_date
          AND attend_status IN ( 'A', 'L' )
          AND user_id = gs_selected-user_id.

    CALL FUNCTION 'Z_BC400_B30_COMP_PERCENTAGE'
      EXPORTING
        iv_act           = cnt_date
        iv_max           = diff_date
      IMPORTING
        ev_percentage    = att_rate
      EXCEPTIONS
        division_by_zero = 1
        OTHERS           = 2.
    IF sy-subrc <> 0.
      att_rate = 0.
    ENDIF.

    IF att_rate < 80.
      total_subsidy = 0.
    ELSE.
      total_subsidy = 20 * gs_round_data-subsidy - ( diff_date - cnt_date ) * gs_round_data-subsidy.
    ENDIF.

    gs_round_data-total_sub = total_subsidy.
    MODIFY gt_round_data FROM gs_round_data.
  ENDLOOP.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form save_data
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM save_data .
  DATA: lt_update TYPE TABLE OF ztattend_cl2t4.

  LOOP AT gt_att_data INTO gs_att_data.
    DATA(ls_db) = CORRESPONDING ztattend_cl2t4( gs_att_data ).
    APPEND ls_db TO lt_update.
  ENDLOOP.

  MODIFY ztattend_cl2t4 FROM TABLE lt_update.

  IF sy-subrc = 0.
    COMMIT WORK.
    MESSAGE s101(zmc_cl2t4).

    " 3. 다시 조회 모드로 전환
    gv_edit_mode = ' '.
    PERFORM set_display_mode. " 모든 필드의 스타일을 mc_style_disabled로 바꾸는 FORM (직접 구현)
  ELSE.
    ROLLBACK WORK.
    MESSAGE e106(zmc_cl2t4).
  ENDIF.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form set_display_mode
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_display_mode .
  LOOP AT gt_att_data INTO gs_att_data.
    DELETE gs_att_data-it_cell_style WHERE fieldname = 'ATTEND_STAT_TXT'.
    CLEAR gs_att_data-lt_scol.
    IF gs_att_data-attend_status = 'L'.
      ls_scol-fname = 'ATTEND_STAT_TXT'.
      ls_scol-color-col = '3'.
      ls_scol-color-int = '1'.
    ELSEIF gs_att_data-attend_status = 'B'.
      ls_scol-fname = 'ATTEND_STAT_TXT'.
      ls_scol-color-col = '7'.
      ls_scol-color-int = '0'.
    ELSEIF gs_att_data-attend_status = 'N'.
      ls_scol-fname = 'ATTEND_STAT_TXT'.
      ls_scol-color-col = '6'.
      ls_scol-color-int = '1'.
    ELSEIF gs_att_data-attend_status = 'P'.
      ls_scol-fname = 'ATTEND_STAT_TXT'.
      ls_scol-color-col = '1'.
      ls_scol-color-int = '0'.
    ELSE.
      CLEAR ls_scol.
    ENDIF.
    APPEND ls_scol TO gs_att_data-lt_scol.
    MODIFY gt_att_data FROM gs_att_data.
  ENDLOOP.

  go_alv->set_ready_for_input( i_ready_for_input = 0 ).
ENDFORM.
*&---------------------------------------------------------------------*
*& Form reset_filter
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM reset_filter .
  CLEAR: pa_uid, pa_name, pa_stat.
  REFRESH: so_cls, so_crs, so_fdt, so_ssn.

  so_fdt-sign = 'I'.
  so_fdt-option = 'BT'.
  so_fdt-low = sy-datum - 7.
  so_fdt-high = sy-datum.

  gs_filter-fieldname = 'ATTEND_DATE'.
  gs_filter-sign = so_fdt-sign.
  gs_filter-option = so_fdt-option.
  gs_filter-low = so_fdt-low.
  gs_filter-high = so_fdt-high.

  DATA: lt_filter TYPE lvc_t_filt. " 빈 필터 테이블

  APPEND so_fdt.
  APPEND gs_filter TO lt_filter.
  CLEAR: so_fdt, gs_filter.



  " 1. ALV에 빈 필터 테이블을 전달하여 기존 필터를 제거
  CALL METHOD go_alv->set_filter_criteria
    EXPORTING
      it_filter = lt_filter.

  " 2. 변경된 필터 상태를 화면에 반영
  PERFORM refresh_alv USING go_alv.
ENDFORM.
