*&---------------------------------------------------------------------*
*& Include          ZPGRADE_CL2T4_F01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Form refresh_alv
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> GO_ALV
*&---------------------------------------------------------------------*
FORM refresh_alv  USING    p_alv TYPE REF TO cl_gui_alv_grid.
  CALL METHOD p_alv->refresh_table_display
*      EXPORTING
*        is_stable      = gs_stable
    EXCEPTIONS
      finished = 1
      OTHERS   = 2.
  IF sy-subrc <> 0.
    MESSAGE e003(ZMC_CL2T4).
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
  gs_layout-grid_title = '성적표'.
  gs_layout-zebra = 'X'.
  gs_layout-cwidth_opt = 'A'.
  gs_layout-sel_mode = 'A'.

  gs_layout-ctab_fname = 'LT_SCOL'.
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
  gs_fcat-fieldname = 'USER_ID'.
  gs_fcat-coltext = '인원번호'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'USER_NAME'.
  gs_fcat-coltext = '성함'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'CRS_NAME'.
  gs_fcat-coltext = '교육과정'.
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
  gs_fcat-fieldname = 'TEST_ID'.
  gs_fcat-coltext = '시험번호'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'TEST_NAME'.
  gs_fcat-coltext = '시험명'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'TEST_DATE'.
  gs_fcat-coltext = '시험일'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'END_POINT'.
  gs_fcat-coltext = '만점'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'POINT'.
  gs_fcat-coltext = '점수'.
  APPEND gs_fcat TO gt_fcat.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form get_grade_data
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM get_grade_data .
  SELECT a~user_id,
         a~user_name,
         c~crs_name,
         c~ssn_id,
         c~cls_name,
         a~test_id,
         a~test_name,
         a~test_date,
         a~end_point,
         a~point
    FROM ZVGRDINFO_CL2T4 AS a LEFT OUTER JOIN ZTCLASSLOG_CL2T4 AS b ON a~user_id = b~user_id
                              LEFT OUTER JOIN ZVCLSINFO_CL2T4 AS c ON b~cls_id = c~cls_id
    INTO CORRESPONDING FIELDS OF TABLE @gt_grade_data
    .

    PERFORM set_color.
  IF sy-subrc <> 0.
    MESSAGE e104(ZMC_CL2T4).
  ENDIF.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form get_class_data
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM get_class_data .
  SELECT *
    INTO CORRESPONDING FIELDS OF TABLE gt_class_data
    FROM zvclsinfo_cl2t4
    WHERE ssn_start <= sy-datum AND ssn_end >= sy-datum.

  IF sy-subrc <> 0.
    MESSAGE e104(ZMC_CL2T4).
  ENDIF.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form set_layout_cls
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_layout_cls .
  gs_layout_cls-grid_title = '현재 개강한 반 리스트'.
  gs_layout_cls-zebra = 'X'.
  gs_layout_cls-cwidth_opt = 'A'.
  gs_layout_cls-sel_mode = 'B'.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form set_fieldcat_cls
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_fieldcat_cls .
  CLEAR gs_fcat_cls.
  gs_fcat_cls-fieldname = 'CLS_ID'.
  gs_fcat_cls-coltext = '반 코드'.
  APPEND gs_fcat_cls TO gt_fcat_cls.

  CLEAR gs_fcat_cls.
  gs_fcat_cls-fieldname = 'CRS_NAME'.
  gs_fcat_cls-coltext = '교육과정명'.
  APPEND gs_fcat_cls TO gt_fcat_cls.

  CLEAR gs_fcat_cls.
  gs_fcat_cls-fieldname = 'SSN_ID'.
  gs_fcat_cls-coltext = '교육회차코드'.
  APPEND gs_fcat_cls TO gt_fcat_cls.

  CLEAR gs_fcat_cls.
  gs_fcat_cls-fieldname = 'CLS_NAME'.
  gs_fcat_cls-coltext = '반'.
  APPEND gs_fcat_cls TO gt_fcat_cls.

  CLEAR gs_fcat_cls.
  gs_fcat_cls-fieldname = 'SSN_START'.
  gs_fcat_cls-coltext = '교육 시작일'.
  APPEND gs_fcat_cls TO gt_fcat_cls.

  CLEAR gs_fcat_cls.
  gs_fcat_cls-fieldname = 'SSN_END'.
  gs_fcat_cls-coltext = '교육 종료일'.
  APPEND gs_fcat_cls TO gt_fcat_cls.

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
  IF gs_class_data-cls_name IS NOT INITIAL.
    CLEAR gs_filter.
    gs_filter-fieldname = 'CLS_NAME'.
    gs_filter-sign = 'I'.
    gs_filter-option = 'CP'.
    gs_filter-low = '*' && gs_class_data-cls_name && '*'.
    APPEND gs_filter TO gt_filter.
  ENDIF.

  IF gs_class_data-ssn_id IS NOT INITIAL.
    CLEAR gs_filter.
    gs_filter-fieldname = 'SSN_ID'.
    gs_filter-sign = 'I'.
    gs_filter-option = 'CP'.
    gs_filter-low = '*' && gs_class_data-ssn_id && '*'.
    APPEND gs_filter TO gt_filter.
  ENDIF.

  IF gs_class_data-crs_name IS NOT INITIAL.
    CLEAR gs_filter.
    gs_filter-fieldname = 'CRS_NAME'.
    gs_filter-sign = 'I'.
    gs_filter-option = 'CP'.
    gs_filter-low = '*' && gs_class_data-crs_name && '*'.
    APPEND gs_filter TO gt_filter.
  ENDIF.

  "필터 적용
  CALL METHOD go_alv_cls->set_filter_criteria
    EXPORTING
      it_filter                 = gt_filter
    EXCEPTIONS
      no_fieldcatalog_available = 1
      OTHERS                    = 2.

  IF sy-subrc <> 0.
    MESSAGE e004(ZMC_CL2T4).
  ENDIF.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form get_test_data
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM get_test_data .
  DATA: lv_from_date TYPE dats.
  lv_from_date = sy-datum - 30.
SELECT *
  FROM zttest_cl2t4
  INTO TABLE @gt_test_data
  ORDER BY test_date DESCENDING.
*  WHERE test_date >= @lv_from_date
*    AND test_date <= @sy-datum.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form set_layout_gd
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_layout_gd .
  gs_layout_gd-grid_title ='채점표'.
  gs_layout_gd-zebra = 'X'.
  gs_layout_gd-cwidth_opt = 'A'.
  gs_layout_gd-sel_mode = 'A'.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form set_fieldcat_gd
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_fieldcat_gd .
  CLEAR gs_fcat_gd.
  gs_fcat_gd-fieldname = 'USER_ID'.
  gs_fcat_gd-coltext = '인원번호'.
  APPEND gs_fcat_gd TO gt_fcat_gd.

  CLEAR gs_fcat_gd.
  gs_fcat_gd-fieldname = 'USER_NAME'.
  gs_fcat_gd-coltext = '성함'.
  APPEND gs_fcat_gd TO gt_fcat_gd.

  CLEAR gs_fcat_gd.
  gs_fcat_gd-fieldname = 'CRS_NAME'.
  gs_fcat_gd-coltext = '교육과정'.
  APPEND gs_fcat_gd TO gt_fcat_gd.

  CLEAR gs_fcat_gd.
  gs_fcat_gd-fieldname = 'SSN_ID'.
  gs_fcat_gd-coltext = '회차'.
  APPEND gs_fcat_gd TO gt_fcat_gd.

  CLEAR gs_fcat_gd.
  gs_fcat_gd-fieldname = 'CLS_NAME'.
  gs_fcat_gd-coltext = '반'.
  APPEND gs_fcat_gd TO gt_fcat_gd.

  CLEAR gs_fcat_gd.
  gs_fcat_gd-fieldname = 'TEST_ID'.
  gs_fcat_gd-coltext = '시험번호'.
  APPEND gs_fcat_gd TO gt_fcat_gd.

  CLEAR gs_fcat_gd.
  gs_fcat_gd-fieldname = 'TEST_NAME'.
  gs_fcat_gd-coltext = '시험명'.
  APPEND gs_fcat_gd TO gt_fcat_gd.

  CLEAR gs_fcat_gd.
  gs_fcat_gd-fieldname = 'TEST_DATE'.
  gs_fcat_gd-coltext = '시험일'.
  APPEND gs_fcat_gd TO gt_fcat_gd.

  CLEAR gs_fcat_gd.
  gs_fcat_gd-fieldname = 'END_POINT'.
  gs_fcat_gd-coltext = '만점'.
  APPEND gs_fcat_gd TO gt_fcat_gd.

  CLEAR gs_fcat_gd.
  gs_fcat_gd-fieldname = 'POINT'.
  gs_fcat_gd-coltext = '점수'.
  gs_fcat_gd-edit = 'X'.
  APPEND gs_fcat_gd TO gt_fcat_gd.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form refresh_grade_data
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM refresh_grade_data .
" 기존 전체 성적 데이터를 다시 읽어옵니다.
  CLEAR gt_grade_data.
  SELECT a~user_id,
         a~user_name,
         c~crs_name,
         c~ssn_id,
         c~cls_name,
         a~test_id,
         a~test_name,
         a~test_date,
         a~end_point,
         a~point
    FROM ZVGRDINFO_CL2T4 AS a LEFT OUTER JOIN ZTCLASSLOG_CL2T4 AS b ON a~user_id = b~user_id
                              LEFT OUTER JOIN ZVCLSINFO_CL2T4 AS c ON b~cls_id = c~cls_id
    INTO CORRESPONDING FIELDS OF TABLE @gt_grade_data
    WHERE a~user_id IN @so_user
      AND a~test_id IN @so_test.

    PERFORM set_color.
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
  CLEAR: gs_class_data.

  DATA: lt_filter TYPE lvc_t_filt. " 빈 필터 테이블

  CALL METHOD go_alv->set_filter_criteria
    EXPORTING
      it_filter = lt_filter.

  PERFORM refresh_alv USING go_alv_cls.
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
    gs_sorter-fieldname = 'TEST_DATE'.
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
*& Form set_color
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_color .
  LOOP AT gt_grade_data INTO gs_grade_data.
    DATA: lv_rate TYPE BC400_PERC.
    CALL FUNCTION 'Z_BC400_B30_COMP_PERCENTAGE'
      EXPORTING
        iv_act                 = gs_grade_data-point
        iv_max                 = gs_grade_data-end_point
     IMPORTING
       EV_PERCENTAGE          = lv_rate
     EXCEPTIONS
       DIVISION_BY_ZERO       = 1
       OTHERS                 = 2
              .
    IF sy-subrc <> 0.
      MESSAGE e040(ZMC_CL2T4).
    ENDIF.

    IF lv_rate >= 80.
      ls_scol-fname = 'POINT'.
      ls_scol-color-col = '5'.
      ls_scol-color-int = '1'.
      APPEND ls_scol TO gs_grade_data-lt_scol.
    ELSEIF lv_rate >= 40.
      ls_scol-fname = 'POINT'.
      ls_scol-color-col = '3'.
      ls_scol-color-int = '1'.
      APPEND ls_scol TO gs_grade_data-lt_scol.
    ELSE.
      ls_scol-fname = 'POINT'.
      ls_scol-color-col = '6'.
      ls_scol-color-int = '0'.
      APPEND ls_scol TO gs_grade_data-lt_scol.
    ENDIF.

    MODIFY gt_grade_data FROM gs_grade_data.
  ENDLOOP.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form set_filter_gd
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_filter_gd .
  CLEAR: gt_filter_gd, gs_filter_gd.

  "학번 필터
  IF so_user IS NOT INITIAL.
    CLEAR gs_filter_gd.
    gs_filter_gd-fieldname = 'USER_ID'.
    gs_filter_gd-sign = so_user-sign.
    gs_filter_gd-option = so_user-option.
    gs_filter_gd-low = so_user-low.
    gs_filter_gd-high = so_user-high.
    APPEND gs_filter_gd TO gt_filter_gd.
  ENDIF.

  "시험번호 필터
  IF so_test IS NOT INITIAL.
    CLEAR gs_filter_gd.
    gs_filter_gd-fieldname = 'TEST_ID'.
    gs_filter_gd-sign = so_test-sign.
    gs_filter_gd-option = so_test-option.
    gs_filter_gd-low = so_test-low.
    gs_filter_gd-high = so_test-high.
    APPEND gs_filter_gd TO gt_filter_gd.
  ENDIF.


  "필터 적용
  CALL METHOD go_alv->set_filter_criteria
    EXPORTING
      it_filter                 = gt_filter_gd
    EXCEPTIONS
      no_fieldcatalog_available = 1
      OTHERS                    = 2.

  IF sy-subrc <> 0.
    MESSAGE e004(ZMC_CL2T4).
  ENDIF.
ENDFORM.
