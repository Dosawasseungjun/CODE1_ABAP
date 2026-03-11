*&---------------------------------------------------------------------*
*& Report ZPROGB30_0030
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zprogb30_0030.

PARAMETERS: pa_car TYPE s_carr_id DEFAULT 'AA'.

DATA: go_docking  TYPE REF TO cl_gui_docking_container,
      "기존에 도킹컨테이너 영역을 나눌 Splitter 생성
      go_splitter TYPE REF TO cl_gui_splitter_container,
      "2개로 나눌거고 그 중에 왼쪽 영역
      go_cont_l   TYPE REF TO cl_gui_container,
      "오른쪽 영역
      go_cont_r   TYPE REF TO cl_gui_container,
      go_alv_l    TYPE REF TO cl_gui_alv_grid,
      go_alv_r    TYPE REF TO cl_gui_alv_grid.

DATA: gt_flight TYPE TABLE OF sflight,
      gt_spfli  TYPE TABLE OF spfli.

AT SELECTION-SCREEN OUTPUT.
  IF go_docking IS INITIAL.
    SELECT * FROM sflight INTO TABLE gt_flight UP TO 20 ROWS WHERE carrid = pa_car.
    SELECT * FROM spfli INTO TABLE gt_spfli UP TO 20 ROWS WHERE carrid = pa_car.
    CHECK sy-subrc = 0. "참이면 아래 로직 실행
    "Docking Container 생성
    CREATE OBJECT go_docking
      EXPORTING
        side      = cl_gui_docking_container=>dock_at_bottom
        extension = 300
        repid     = sy-repid
        dynnr     = sy-dynnr.

**********************************************************************
    " Container 영역 분할 (1행 2열로)
    CREATE OBJECT go_splitter
      EXPORTING
        parent  = go_docking
        rows    = 1
        columns = 2.

    " 분할된 영역의 Container를 각각 가져오기
    CALL METHOD go_splitter->get_container
      EXPORTING
        row       = 1
        column    = 1
      RECEIVING
        container = go_cont_l.

    CALL METHOD go_splitter->get_container
      EXPORTING
        row       = 1
        column    = 2
      RECEIVING
        container = go_cont_r.

    " 각 영역에 ALV 배치
    CREATE OBJECT go_alv_l EXPORTING i_parent = go_cont_l.
    CREATE OBJECT go_alv_r EXPORTING i_parent = go_cont_r.
**********************************************************************

    "Docking Container에 ALV 생성
*    CREATE OBJECT go_alv EXPORTING i_parent = go_docking.

    "Data display
    CALL METHOD go_alv_l->set_table_for_first_display
      EXPORTING
        i_structure_name              = 'SPFLI'
*       is_layout                     =
      CHANGING
        it_outtab                     = gt_spfli
*       it_fieldcatalog               =
      EXCEPTIONS
        invalid_parameter_combination = 1
        program_error                 = 2
        too_many_lines                = 3
        OTHERS                        = 4.
    IF sy-subrc <> 0.
      MESSAGE '데이터 조회 중 오류 발생' TYPE 'E'.
    ENDIF.

    CALL METHOD go_alv_r->set_table_for_first_display
      EXPORTING
        i_structure_name              = 'SFLIGHT'
*       is_layout                     =
      CHANGING
        it_outtab                     = gt_flight
*       it_fieldcatalog               =
      EXCEPTIONS
        invalid_parameter_combination = 1
        program_error                 = 2
        too_many_lines                = 3
        OTHERS                        = 4.
    IF sy-subrc <> 0.
      MESSAGE '데이터 조회 중 오류 발생' TYPE 'E'.
    ENDIF.
  ELSE.
    SELECT * FROM sflight INTO TABLE gt_flight
      UP TO 20 ROWS
      WHERE carrid = pa_car.
      SELECT * FROM spfli INTO TABLE gt_spfli UP TO 20 ROWS WHERE carrid = pa_car.
    IF sy-subrc = 0.
      CALL METHOD go_alv_l->refresh_table_display
        EXCEPTIONS
          finished = 1
          OTHERS   = 2.
      IF sy-subrc <> 0.
        MESSAGE 'Refresh 작업 중 오류 발생' TYPE 'E'.
      ENDIF.
      CALL METHOD go_alv_r->refresh_table_display
        EXCEPTIONS
          finished = 1
          OTHERS   = 2.
      IF sy-subrc <> 0.
        MESSAGE 'Refresh 작업 중 오류 발생' TYPE 'E'.
      ENDIF.
    ENDIF.
  ENDIF.


START-OF-SELECTION.
