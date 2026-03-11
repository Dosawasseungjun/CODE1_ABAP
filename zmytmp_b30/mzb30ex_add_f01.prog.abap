*&---------------------------------------------------------------------*
*& Include          MZB30EX_F01
*&---------------------------------------------------------------------*
FORM get_alv  USING    p_cont TYPE REF TO cl_gui_custom_container
                       p_alv TYPE REF TO cl_gui_alv_grid
                       VALUE(p_area) TYPE scrfname.
  IF p_area <> 'NO_AREA'.
    CREATE OBJECT p_cont
      EXPORTING
        container_name              = p_area
      EXCEPTIONS
        cntl_error                  = 1
        cntl_system_error           = 2
        create_error                = 3
        lifetime_error              = 4
        lifetime_dynpro_dynpro_link = 5
        OTHERS                      = 6.
    IF sy-subrc <> 0.
      MESSAGE 'Container 생성 중 오류!' TYPE 'E'.
    ENDIF.
  ENDIF.

  " 3. ALV Grid 객체 생성
  CREATE OBJECT p_alv
    EXPORTING
      i_parent          = p_cont
    EXCEPTIONS
      error_cntl_create = 1
      error_cntl_init   = 2
      error_cntl_link   = 3
      error_dp_create   = 4
      OTHERS            = 5.
  IF sy-subrc <> 0.
    MESSAGE 'ALV Grid 생성 중에 오류' TYPE 'E'.
  ENDIF.
ENDFORM.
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
    MESSAGE 'Refresh 작업 중 오류 발생' TYPE 'E'.
  ENDIF.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form set_fieldcat_flight
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_fieldcat_flight .
  CLEAR gs_fcat_sflight_l.
  gs_fcat_sflight_l-fieldname = 'FLDATE'.
  gs_fcat_sflight_l-no_out = 'X'.
  APPEND gs_fcat_sflight_l TO gt_fcat_sflight_l.

  CLEAR gs_fcat_sflight_l.
  gs_fcat_sflight_l-fieldname = 'SEATSOCC'.
  gs_fcat_sflight_l-no_out = 'X'.
  APPEND gs_fcat_sflight_l TO gt_fcat_sflight_l.

  CLEAR gs_fcat_sflight_l.
  gs_fcat_sflight_l-fieldname = 'PAYMENTSUM'.
  gs_fcat_sflight_l-no_out = 'X'.
  APPEND gs_fcat_sflight_l TO gt_fcat_sflight_l.

  CLEAR gs_fcat_sflight_l.
  gs_fcat_sflight_l-fieldname = 'SEATSOCC_B'.
  gs_fcat_sflight_l-no_out = 'X'.
  APPEND gs_fcat_sflight_l TO gt_fcat_sflight_l.

  CLEAR gs_fcat_sflight_l.
  gs_fcat_sflight_l-fieldname = 'SEATSOCC_F'.
  gs_fcat_sflight_l-no_out = 'X'.
  APPEND gs_fcat_sflight_l TO gt_fcat_sflight_l.

  CLEAR gs_fcat_sflight_l.
  gs_fcat_sflight_l-fieldname = 'CARRID'.
  gs_fcat_sflight_l-tooltip = '항공사'.
  gs_fcat_sflight_l-col_pos = 1.
  APPEND gs_fcat_sflight_l TO gt_fcat_sflight_l.

  CLEAR gs_fcat_sflight_l.
  gs_fcat_sflight_l-fieldname = 'CONNID'.
  gs_fcat_sflight_l-tooltip = '항공사 번호'.
  gs_fcat_sflight_l-col_pos = 2.
  APPEND gs_fcat_sflight_l TO gt_fcat_sflight_l.

  CLEAR gs_fcat_sflight_l.
  gs_fcat_sflight_l-fieldname = 'CITYFROM'.
  gs_fcat_sflight_l-tooltip = '도착지'.
  gs_fcat_Sflight_l-coltext = 'CITYFROM'.
  gs_fcat_sflight_l-col_pos = 3.
  APPEND gs_fcat_sflight_l TO gt_fcat_sflight_l.

  CLEAR gs_fcat_sflight_l.
  gs_fcat_sflight_l-fieldname = 'CITYTO'.
  gs_fcat_sflight_l-tooltip = '출발지'.
  gs_fcat_sflight_l-col_pos = 4.
  gs_fcat_Sflight_l-coltext = 'CITYTO'.
  APPEND gs_fcat_sflight_l TO gt_fcat_sflight_l.

  CLEAR gs_fcat_sflight_l.
  gs_fcat_sflight_l-fieldname = 'PRICE'.
  gs_fcat_sflight_l-tooltip = '가격'.
  APPEND gs_fcat_sflight_l TO gt_fcat_sflight_l.

  CLEAR gs_fcat_sflight_l.
  gs_fcat_sflight_l-fieldname = 'CURRENCY'.
  gs_fcat_sflight_l-tooltip = '화폐단위'.
  APPEND gs_fcat_sflight_l TO gt_fcat_sflight_l.

  CLEAR gs_fcat_sflight_l.
  gs_fcat_sflight_l-fieldname = 'PLANETYPE'.
  gs_fcat_sflight_l-tooltip = '항공기 타입'.
  APPEND gs_fcat_sflight_l TO gt_fcat_sflight_l.

  CLEAR gs_fcat_sflight_l.
  gs_fcat_sflight_l-fieldname = 'SEATSMAX'.
  gs_fcat_Sflight_l-coltext = 'SEATSMAX Econ.'.
  gs_fcat_sflight_l-tooltip = '이코노미 총 좌석수'.
  APPEND gs_fcat_sflight_l TO gt_fcat_sflight_l.

  CLEAR gs_fcat_sflight_l.
  gs_fcat_sflight_l-fieldname = 'SEATSMAX_B'.
  gs_fcat_Sflight_l-coltext = 'SEATSMAX Bus.'.
  gs_fcat_sflight_l-tooltip = '비즈니스 총 좌석수'.
  APPEND gs_fcat_sflight_l TO gt_fcat_sflight_l.

  CLEAR gs_fcat_sflight_l.
  gs_fcat_sflight_l-fieldname = 'SEATSMAX_F'.
  gs_fcat_Sflight_l-coltext = 'SEATSMAX 1st.'.
  gs_fcat_sflight_l-tooltip = '퍼스트클래스 총 좌석수'.
  APPEND gs_fcat_sflight_l TO gt_fcat_sflight_l.

**********************************************************************
  CLEAR gs_fcat_sflight_r.
  gs_fcat_sflight_r-fieldname = 'CARRID'.
  gs_fcat_sflight_r-tooltip = '항공사'.
  gs_fcat_sflight_r-col_pos = 1.
  APPEND gs_fcat_sflight_r TO gt_fcat_sflight_r.

  CLEAR gs_fcat_sflight_r.
  gs_fcat_sflight_r-fieldname = 'CONNID'.
  gs_fcat_sflight_r-tooltip = '항공사 번호'.
  gs_fcat_sflight_r-col_pos = 2.
  APPEND gs_fcat_sflight_r TO gt_fcat_sflight_r.

  CLEAR gs_fcat_sflight_r.
  gs_fcat_sflight_r-fieldname = 'FLDATE'.
  gs_fcat_sflight_r-tooltip = '출발 날짜'.
  gs_fcat_sflight_r-col_pos = 3.
  APPEND gs_fcat_sflight_r TO gt_fcat_sflight_r.

  CLEAR gs_fcat_sflight_r.
  gs_fcat_sflight_r-fieldname = 'PAYMENTSUM'.
  gs_fcat_sflight_r-tooltip = '예약 건수'.
  gs_fcat_sflight_r-col_pos = 4.
  APPEND gs_fcat_sflight_r TO gt_fcat_sflight_r.

  CLEAR gs_fcat_sflight_r.
  gs_fcat_sflight_r-fieldname = 'SEATSOCC'.
  gs_fcat_sflight_r-tooltip = '이코노미 점유 좌석 수'.
  gs_fcat_sflight_r-col_pos = 5.
  APPEND gs_fcat_sflight_r TO gt_fcat_sflight_r.

  CLEAR gs_fcat_sflight_r.
  gs_fcat_sflight_r-fieldname = 'SEATSREMAIN'.
  gs_fcat_sflight_r-tooltip = '이코노미 남은 좌석 수'.
  gs_fcat_Sflight_r-coltext = 'SEATSREMAIN Econ.'.
  gs_fcat_sflight_r-col_pos = 6.
  APPEND gs_fcat_sflight_r TO gt_fcat_sflight_r.

  CLEAR gs_fcat_sflight_r.
  gs_fcat_sflight_r-fieldname = 'SEATSOCC_B'.
  gs_fcat_sflight_r-tooltip = '비즈니스 점유 좌석 수'.
  gs_fcat_sflight_r-col_pos = 7.
  APPEND gs_fcat_sflight_r TO gt_fcat_sflight_r.

  CLEAR gs_fcat_sflight_r.
  gs_fcat_sflight_r-fieldname = 'SEATSREMAIN_B'.
  gs_fcat_sflight_r-tooltip = '비즈니스 남은 좌석 수'.
  gs_fcat_Sflight_r-coltext = 'SEATSREMAIN Bus.'.
  gs_fcat_sflight_r-col_pos = 8.
  APPEND gs_fcat_sflight_r TO gt_fcat_sflight_r.

  CLEAR gs_fcat_sflight_r.
  gs_fcat_sflight_r-fieldname = 'SEATSOCC_F'.
  gs_fcat_sflight_r-tooltip = '퍼스트클래스 점유 좌석 수'.
  gs_fcat_sflight_r-col_pos = 9.
  APPEND gs_fcat_sflight_r TO gt_fcat_sflight_r.

  CLEAR gs_fcat_sflight_r.
  gs_fcat_sflight_r-fieldname = 'SEATSREMAIN_F'.
  gs_fcat_Sflight_r-coltext = 'SEATSREMAIN 1st.'.
  gs_fcat_sflight_r-tooltip = '퍼스트클래스 남은 좌석 수'.
  gs_fcat_sflight_r-col_pos = 10.
  APPEND gs_fcat_sflight_r TO gt_fcat_sflight_r.

  CLEAR gs_fcat_sflight_r.
  gs_fcat_sflight_r-fieldname = 'RATE_DISP'.
  gs_fcat_sflight_r-coltext = 'Rate'.
  gs_fcat_sflight_r-tooltip = '예매율'.
*  gs_fcat_sflight_r-decimals_o = 2.
*  gs_fcat_sflight_r-decimals = 2.
  gs_fcat_sflight_r-outputlen = 8.
  gs_fcat_sflight_r-col_pos = 11.
  APPEND gs_fcat_sflight_r TO gt_fcat_sflight_r.

  CLEAR gs_fcat_sflight_r.
  gs_fcat_sflight_r-fieldname = 'PRICE'.
  gs_fcat_sflight_r-no_out = 'X'.
  APPEND gs_fcat_sflight_r TO gt_fcat_sflight_r.

  CLEAR gs_fcat_sflight_r.
  gs_fcat_sflight_r-fieldname = 'CURRENCY'.
  gs_fcat_sflight_r-no_out = 'X'.
  APPEND gs_fcat_sflight_r TO gt_fcat_sflight_r.

  CLEAR gs_fcat_sflight_r.
  gs_fcat_sflight_r-fieldname = 'PLANETYPE'.
  gs_fcat_sflight_r-no_out = 'X'.
  APPEND gs_fcat_sflight_r TO gt_fcat_sflight_r.

  CLEAR gs_fcat_sflight_r.
  gs_fcat_sflight_r-fieldname = 'SEATSMAX'.
  gs_fcat_sflight_r-no_out = 'X'.
  APPEND gs_fcat_sflight_r TO gt_fcat_sflight_r.

  CLEAR gs_fcat_sflight_r.
  gs_fcat_sflight_r-fieldname = 'SEATSMAX_B'.
  gs_fcat_sflight_r-no_out = 'X'.
  APPEND gs_fcat_sflight_r TO gt_fcat_sflight_r.

  CLEAR gs_fcat_sflight_r.
  gs_fcat_sflight_r-fieldname = 'SEATSMAX_F'.
  gs_fcat_sflight_r-no_out = 'X'.
  APPEND gs_fcat_sflight_r TO gt_fcat_sflight_r.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form set_layout_flight
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_layout_flight .
  gs_layo_sflight-cwidth_opt = 'A'.
  gs_layo_sflight-zebra = 'X'.

  gs_layo_sflight-info_fname = 'COL_FLD'.
  gs_layo_sflight-excp_fname = 'EXCP_FLD'.
  gs_layo_sflight-excp_led = 'X'.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form get_custom_data
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM get_custom_data .
*  IF zallflightb30-customid IS NOT INITIAL
*      AND scustom IS INITIAL.
  SELECT *
    FROM ztscustom_cl204
*    UP TO 100 ROWS
    INTO CORRESPONDING FIELDS OF TABLE gt_scustom
    ORDER BY id.
*  ENDIF.


  DATA: BEGIN OF gs_book_his,
          customid TYPE s_customer,
          cnt      TYPE i,
          odate    TYPE dats,
        END OF gs_book_his.
  DATA: gt_book_his LIKE TABLE OF gs_book_his.

  SELECT customid COUNT(*) MAX( order_date )
    FROM  ztsbook_cl204
*    UP TO 100 ROWS
    INTO TABLE gt_book_his
    GROUP BY customid.

  LOOP AT gt_scustom INTO gs_scustom.
    READ TABLE gt_book_his INTO gs_book_his WITH KEY customid = gs_scustom-id.

    " 예약 이력 확인
    IF sy-subrc = 0.
      gs_cell_style_custom-fieldname = 'RESERVE_HISTORY'.
      gs_cell_style_custom-style = cl_gui_alv_grid=>mc_style_button.
      APPEND gs_cell_style_custom TO gs_scustom-it_cell_style.
      gs_scustom-reserve_history = 'Details'. "버튼 텍스트
    ENDIF.

    " 휴면 고객 여부
    DATA: gi_diff TYPE i.
    gi_diff = sy-datum - gs_book_his-odate.

    IF gi_diff >= 90.
      gs_scustom-dormancy = '휴면 고객'.
    ENDIF.

    MODIFY gt_scustom FROM gs_scustom TRANSPORTING it_cell_style reserve_history dormancy.
  ENDLOOP.


  IF sy-subrc <> 0.
    MESSAGE '데이터가 존재하지 않습니다.' TYPE 'E'.
  ELSE.

  ENDIF.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form set_layout_custom
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_layout_custom .
  gs_layout_custom-stylefname = 'IT_CELL_STYLE'.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form set_fieldcat_custom
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_fieldcat_custom .
  CLEAR gs_fcat_custom.
  gs_fcat_custom-fieldname = 'RESERVE_HISTORY'.
  gs_fcat_custom-coltext = 'history'.
  APPEND gs_fcat_custom TO gt_fcat_custom.

  CLEAR gs_fcat_custom.
  gs_fcat_custom-fieldname = 'DORMANCY'.
  gs_fcat_custom-coltext = 'Dormancy'.
  APPEND gs_fcat_custom TO gt_fcat_custom.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form get_sbook_data
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> ES_ROW_NO_ROW_ID
*&---------------------------------------------------------------------*
FORM get_sbook_data  USING    pv_row_id.
  SELECT *
    FROM sbook
    INTO TABLE gt_sbook
    WHERE customid = pv_row_id.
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
        ls_index_row  TYPE lvc_s_row.

  CALL METHOD go_alv_custom->get_selected_rows
    IMPORTING
      et_index_rows = lt_index_rows.

  IF lt_index_rows IS INITIAL.
    MESSAGE '변결할 데이터를 선택하세요' TYPE 'I'.
    EXIT.
  ENDIF.

  " 기존에 변경모드로 설정되어있던 셀들 초기화
*  LOOP AT gt_data INTO gs_data WHERE it_cell_style IS NOT INITIAL.
*    DELETE gs_data-it_cell_style WHERE fieldname = 'INVOICE'.
*    MODIFY gt_data FROM gs_data TRANSPORTING it_cell_style.
*  ENDLOOP.

  " 선택한 Row기준으로 변경모드 세팅
  LOOP AT lt_index_rows INTO ls_index_row.
    CLEAR: gs_scustom, gs_cell_style_custom.
    READ TABLE gt_scustom INTO gs_scustom INDEX ls_index_row-index.
    IF sy-subrc = 0.
      gs_cell_style_custom-fieldname = 'NAME'.
      gs_cell_style_custom-style = cl_gui_alv_grid=>mc_style_enabled.
      INSERT gs_cell_style_custom INTO TABLE gs_scustom-it_cell_style.

      gs_cell_style_custom-fieldname = 'FORM'.
      gs_cell_style_custom-style = cl_gui_alv_grid=>mc_style_enabled.
      INSERT gs_cell_style_custom INTO TABLE gs_scustom-it_cell_style.

      gs_cell_style_custom-fieldname = 'STREET'.
      gs_cell_style_custom-style = cl_gui_alv_grid=>mc_style_enabled.
      INSERT gs_cell_style_custom INTO TABLE gs_scustom-it_cell_style.

      gs_cell_style_custom-fieldname = 'POSTBOX'.
      gs_cell_style_custom-style = cl_gui_alv_grid=>mc_style_enabled.
      INSERT gs_cell_style_custom INTO TABLE gs_scustom-it_cell_style.

      gs_cell_style_custom-fieldname = 'POSTCODE'.
      gs_cell_style_custom-style = cl_gui_alv_grid=>mc_style_enabled.
      INSERT gs_cell_style_custom INTO TABLE gs_scustom-it_cell_style.

      gs_cell_style_custom-fieldname = 'CITY'.
      gs_cell_style_custom-style = cl_gui_alv_grid=>mc_style_enabled.
      INSERT gs_cell_style_custom INTO TABLE gs_scustom-it_cell_style.

      gs_cell_style_custom-fieldname = 'COUNTRY'.
      gs_cell_style_custom-style = cl_gui_alv_grid=>mc_style_enabled.
      INSERT gs_cell_style_custom INTO TABLE gs_scustom-it_cell_style.

      gs_cell_style_custom-fieldname = 'REGION'.
      gs_cell_style_custom-style = cl_gui_alv_grid=>mc_style_enabled.
      INSERT gs_cell_style_custom INTO TABLE gs_scustom-it_cell_style.

      gs_cell_style_custom-fieldname = 'TELEPHONE'.
      gs_cell_style_custom-style = cl_gui_alv_grid=>mc_style_enabled.
      INSERT gs_cell_style_custom INTO TABLE gs_scustom-it_cell_style.

      gs_cell_style_custom-fieldname = 'CUSTTYPE'.
      gs_cell_style_custom-style = cl_gui_alv_grid=>mc_style_enabled.
      INSERT gs_cell_style_custom INTO TABLE gs_scustom-it_cell_style.

      gs_cell_style_custom-fieldname = 'DISCOUNT'.
      gs_cell_style_custom-style = cl_gui_alv_grid=>mc_style_enabled.
      INSERT gs_cell_style_custom INTO TABLE gs_scustom-it_cell_style.

      gs_cell_style_custom-fieldname = 'LANGU'.
      gs_cell_style_custom-style = cl_gui_alv_grid=>mc_style_enabled.
      INSERT gs_cell_style_custom INTO TABLE gs_scustom-it_cell_style.

      gs_cell_style_custom-fieldname = 'EMAIL'.
      gs_cell_style_custom-style = cl_gui_alv_grid=>mc_style_enabled.
      INSERT gs_cell_style_custom INTO TABLE gs_scustom-it_cell_style.

      gs_cell_style_custom-fieldname = 'WEBUSER'.
      gs_cell_style_custom-style = cl_gui_alv_grid=>mc_style_enabled.
      INSERT gs_cell_style_custom INTO TABLE gs_scustom-it_cell_style.

      MODIFY gt_scustom FROM gs_scustom INDEX ls_index_row-index TRANSPORTING it_cell_style.
    ENDIF.
  ENDLOOP.

  " Edit 활성화
  CALL METHOD go_alv_custom->set_ready_for_input
    EXPORTING
      i_ready_for_input = 1.

  " ALV Refresh
  PERFORM refresh_alv USING go_alv_custom.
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
  DATA: lt_save TYPE TABLE OF scustom.

  " 1. 인터널 테이블 데이터 최신화
  go_alv_custom->check_changed_data( ).

  " 2. (선택사항) 변경된 데이터만 추출하거나 전체를 업데이트
  " 실무에서는 보통 업데이트 전 유효성 검사(Validation)를 수행합니다.

  " 3. DB 반영 (UPDATE 또는 MODIFY 구문 사용)
  " gt_scustom 구조가 DB 테이블 scustom과 일치한다고 가정할 때:
  MOVE-CORRESPONDING gt_scustom TO lt_save. " Style 테이블 등은 제외하고 데이터만 복사

  MODIFY ztscustom_cl204 FROM TABLE lt_save.

  IF sy-subrc = 0.
    COMMIT WORK. " DB 확정
    MESSAGE '성공적으로 저장되었습니다.' TYPE 'S'.

    " 4. 저장 후 편집 모드 해제 (필요 시)
    PERFORM disable_edit_mode.
  ELSE.
    ROLLBACK WORK. " 오류 시 취소
    MESSAGE '저장 중 오류가 발생했습니다.' TYPE 'E'.
  ENDIF.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form disable_edit_mode
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM disable_edit_mode .
*DATA: ls_cell_style TYPE lvc_s_styl.

  " 1. 전체 데이터의 Cell Style 초기화 (편집 모드 제거)
  LOOP AT gt_scustom INTO gs_scustom.
    " 모든 편집 스타일 삭제
*    CLEAR gs_scustom-it_cell_style.

    " 만약 특정 필드만 잠그고 싶다면 아래처럼 사용하세요.
    DELETE gs_scustom-it_cell_style
    WHERE fieldname = 'NAME'
      OR fieldname = 'FORM'
      OR fieldname = 'STREET'
      OR fieldname = 'POSTBOX'
      OR fieldname = 'POSTCODE'
      OR fieldname = 'CITY'
      OR fieldname = 'COUNTRY'
      OR fieldname = 'REGION'
      OR fieldname = 'TELEPHONE'
      OR fieldname = 'CUSTTYPE'
      OR fieldname = 'DISCOUNT'
      OR fieldname = 'LANGU'
      OR fieldname = 'EMAIL'
      OR fieldname = 'WEBUSER'.


    MODIFY gt_scustom FROM gs_scustom.
  ENDLOOP.

  " 2. ALV 전체 입력 가능 상태 해제
  CALL METHOD go_alv_custom->set_ready_for_input
    EXPORTING
      i_ready_for_input = 0. " 0: 조회 모드, 1: 편집 모드

  " 3. 변경된 스타일 반영을 위한 리프레쉬
  " (이때는 데이터 자체가 아니라 스타일 설정이 바뀐 것이므로 일반 리프레쉬를 씁니다)
  PERFORM refresh_alv USING go_alv_custom.

*  MESSAGE '편집 모드가 해제되었습니다.' TYPE 'S'.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form get_book_scol
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM get_book_scol .
  DATA: ls_scol TYPE lvc_s_scol.
  LOOP AT gt_book_data INTO gs_book_data.
*    CLEAR ls_resv-lt_scol.
    IF gs_book_data-smoker = 'X'.
      ls_scol-fname = 'SMOKER'.
      ls_scol-color-col = '3'.
      ls_scol-color-int = '1'.
      ls_scol-color-inv = '0'.
      APPEND ls_scol TO gs_book_data-lt_scol.
    ENDIF.

    IF gs_book_data-cancelled = 'X'.
      ls_scol-fname = 'CANCELLED'.
      ls_scol-color-col = '6'.
      ls_scol-color-int = '1'.
      ls_scol-color-inv = '0'.
      APPEND ls_scol TO gs_book_data-lt_scol.
    ENDIF.
    MODIFY gt_book_data FROM gs_book_data.
  ENDLOOP.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form delete_data
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM delete_data .
  DATA: lt_index_rows TYPE lvc_t_row,
        ls_index_row  TYPE lvc_s_row.

  DATA: lt_delete_db TYPE TABLE OF ztscustom_cl204,
        ls_delete_db TYPE ztscustom_cl204.

  CALL METHOD go_alv_custom->get_selected_rows
    IMPORTING
      et_index_rows = lt_index_rows.

  IF lt_index_rows IS INITIAL.
    MESSAGE '삭제할 데이터를 선택하세요' TYPE 'I'.
    EXIT.
  ENDIF.

  LOOP AT lt_index_rows INTO ls_index_row.
    READ TABLE gt_scustom INTO gs_scustom INDEX ls_index_row-index.

    MOVE-CORRESPONDING gs_scustom TO ls_delete_db.
    APPEND ls_delete_db TO lt_delete_db.
  ENDLOOP.

  IF lt_delete_db IS NOT INITIAL.
    DELETE ztscustom_cl204 FROM TABLE lt_delete_db.

    IF sy-subrc = 0.
      COMMIT WORK. " DB 반영 확정

      " 화면(Internal Table)에서도 삭제 (선택된 행 지우기)
      " 뒤에서부터 지워야 인덱스가 안 바뀜!
      SORT lt_index_rows BY index DESCENDING.
      LOOP AT lt_index_rows INTO ls_index_row.
        DELETE gt_scustom INDEX ls_index_row-index.
      ENDLOOP.
      PERFORM refresh_alv USING go_alv_custom.
      MESSAGE '성공적으로 삭제되었습니다.' TYPE 'S'.
    ELSE.
      ROLLBACK WORK.
      MESSAGE 'DB 삭제 중 오류가 발생했습니다.' TYPE 'E'.
    ENDIF.
  ENDIF.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form insert_data
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM insert_data .
  DATA: lv_number TYPE numc10.

  CALL FUNCTION 'NUMBER_GET_NEXT'
    EXPORTING
      nr_range_nr             = 'A1'
      object                  = 'ZNUM_B20'
*     QUANTITY                = '1'
*     SUBOBJECT               = ' '
*     TOYEAR                  = '0000'
*     IGNORE_BUFFER           = ' '
    IMPORTING
      number                  = lv_number
*     QUANTITY                =
*     RETURNCODE              =
    EXCEPTIONS
      interval_not_found      = 1
      number_range_not_intern = 2
      object_not_found        = 3
      quantity_is_0           = 4
      quantity_is_not_1       = 5
      interval_overflow       = 6
      buffer_overflow         = 7
      OTHERS                  = 8.

  DATA: ls_scustom TYPE ztscustom_cl204.
  ls_scustom-id = lv_number.
  ls_scustom-name = ztscustom_cl204-name.
  ls_scustom-form = ztscustom_cl204-form.
  ls_scustom-street = ztscustom_cl204-street.
  ls_scustom-postbox = ztscustom_cl204-postbox.
  ls_scustom-postcode = ztscustom_cl204-postcode.
  ls_scustom-city = ztscustom_cl204-city.
  ls_scustom-country = ztscustom_cl204-country.
  ls_scustom-region = ztscustom_cl204-region.
  ls_scustom-telephone = ztscustom_cl204-telephone.
  ls_scustom-custtype = ztscustom_cl204-custtype.
  ls_scustom-discount = ztscustom_cl204-discount.
  ls_scustom-langu = ztscustom_cl204-langu.
  ls_scustom-email = ztscustom_cl204-email.
  ls_scustom-webuser = ztscustom_cl204-webuser.


  INSERT ztscustom_cl204 FROM ls_scustom.

  IF sy-subrc = 0.
    COMMIT WORK. " DB 반영 확정
    APPEND CORRESPONDING #( ls_scustom ) TO gt_scustom.
    PERFORM refresh_alv USING go_alv_custom.
    MESSAGE '성공적으로 추가되었습니다.' TYPE 'S'.
  ELSE.
    ROLLBACK WORK.
    MESSAGE 'DB 추가 중 오류가 발생했습니다.' TYPE 'E'.
  ENDIF.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form set_fieldcat_book
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_fieldcat_book .
 CLEAR gs_fcat_book.
 gs_fcat_book-FIELDNAME = 'CANCELLED'.
 gs_fcat_book-CHECKBOX = 'X'.     "체크박스로 표시
 gs_fcat_book-edit = 'X'.
 APPEND gs_fcat_book TO gt_fcat_book.

  CLEAR gs_fcat_book.
 gs_fcat_book-FIELDNAME = 'CUSTOMID'.
 gs_fcat_book-REF_FIELD = 'CUSTOMID'. "참조필드
 gs_fcat_book-REF_TABLE = 'SBOOK'. "참조테이블
 gs_fcat_book-col_pos = 5. "컬럼 위치
 gs_fcat_book-hotspot = 'X'. "밑줄(링크) 적용
 APPEND gs_fcat_book TO gt_fcat_book.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form save_book_data
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM save_book_data .
  DATA: lt_save TYPE TABLE OF ztsbook_cl204.

  " 1. 인터널 테이블 데이터 최신화
  go_alv_book->check_changed_data( ).

  " 2. (선택사항) 변경된 데이터만 추출하거나 전체를 업데이트
  " 실무에서는 보통 업데이트 전 유효성 검사(Validation)를 수행합니다.

  " 3. DB 반영 (UPDATE 또는 MODIFY 구문 사용)
  " gt_scustom 구조가 DB 테이블 scustom과 일치한다고 가정할 때:
  MOVE-CORRESPONDING gt_book_data TO lt_save. " Style 테이블 등은 제외하고 데이터만 복사

  MODIFY ztsbook_cl204 FROM TABLE lt_save.

  IF sy-subrc = 0.
    COMMIT WORK. " DB 확정
    MESSAGE '성공적으로 저장되었습니다.' TYPE 'S'.

    " 4. 저장 후 편집 모드 해제 (필요 시)
*    PERFORM disable_edit_mode_book.
  ELSE.
    ROLLBACK WORK. " 오류 시 취소
    MESSAGE '저장 중 오류가 발생했습니다.' TYPE 'E'.
  ENDIF.
ENDFORM.
