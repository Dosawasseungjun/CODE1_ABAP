*&---------------------------------------------------------------------*
*& Report ZPROGB00_0030
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZPROGB00_0040.

PARAMETERS: pa_car TYPE S_CARR_ID DEFAULT 'AA'.

DATA: go_docking TYPE REF TO cl_gui_docking_container,
      go_splitter TYPE REF TO cl_gui_splitter_container,
      go_cont_l TYPE REF TO cl_gui_container,
      go_cont_r TYPE REF TO cl_gui_container,
      go_alv_l TYPE REF TO cl_gui_alv_grid,
      go_alv_r TYPE REF TO cl_gui_alv_grid,
      OK_CODE TYPE SY-UCOMM.

DATA: gt_flight TYPE TABLE OF sflight,
      gt_spfli TYPE TABLE OF spfli,
      gs_spfli TYPE SPFLI.

CLASS lcl_event_handler DEFINITION.
  PUBLIC SECTION.
    CLASS-METHODS: on_double_click FOR EVENT double_click
      OF cl_gui_alv_grid IMPORTING es_row_no e_column sender.
ENDCLASS.

CLASS lcl_event_handler IMPLEMENTATION.
  METHOD on_double_click.
    IF sender = go_alv_r.
      READ TABLE gt_spfli INTO gs_spfli INDEX es_row_no-row_id.

      SELECT * FROM sflight INTO TABLE gt_flight
        WHERE carrid = gs_spfli-carrid AND connid = gs_spfli-connid.

      IF sy-subrc = 0.
        CALL METHOD go_alv_l->refresh_table_display( ).
      ENDIF.
    ENDIF.
  ENDMETHOD.
ENDCLASS.

START-OF-SELECTION.
PERFORM GET_DATA.
CALL SCREEN 100.

*&---------------------------------------------------------------------*
*& Module INIT_ALV OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE init_alv OUTPUT.
  IF go_docking IS INITIAL.
    "Docking Container 생성
    CREATE OBJECT go_docking
      EXPORTING
        side      = cl_gui_docking_container=>dock_at_top
        extension = 1000
        repid     = sy-repid
        dynnr     = sy-dynnr.

    " Container 영역 분할 (1행 2열로)
    CREATE OBJECT go_splitter
    EXPORTING parent  = go_docking
              rows    = 2
              columns = 1.

    " 분할된 영역의 Container를 각각 가져오기
    CALL METHOD go_splitter->get_container
    EXPORTING row = 2
              column = 1
    RECEIVING container = go_cont_l.

    CALL METHOD go_splitter->get_container
    EXPORTING row = 1
              column = 1
    RECEIVING container = go_cont_r.

    " 각 영역에 ALV 배치
    CREATE OBJECT go_alv_l EXPORTING i_parent = go_cont_l.
    CREATE OBJECT go_alv_r EXPORTING i_parent = go_cont_r.

    SET HANDLER lcl_event_handler=>on_double_click FOR go_alv_r.
*    SET HANDLER lcl_event_handler=>on_double_click FOR go_alv_l.
    "Data display
    CALL METHOD go_alv_l->set_table_for_first_display
      EXPORTING
        i_structure_name              = 'SFLIGHT'
*        is_layout                     =
      CHANGING
        it_outtab                     = gt_flight
*        it_fieldcatalog               =
      EXCEPTIONS
        invalid_parameter_combination = 1
        program_error                 = 2
        too_many_lines                = 3
        others                        = 4 .

    CALL METHOD go_alv_r->set_table_for_first_display
      EXPORTING
        i_structure_name              = 'SPFLI'
*        is_layout                     =
      CHANGING
        it_outtab                     = gt_spfli
*        it_fieldcatalog               =
      EXCEPTIONS
        invalid_parameter_combination = 1
        program_error                 = 2
        too_many_lines                = 3
        others                        = 4 .
    IF sy-subrc <> 0.
      MESSAGE '데이터 조회 중 오류 발생' TYPE 'E'.
    ENDIF.
    ELSE.
      PERFORM refresh_alv USING go_alv_l.
      PERFORM refresh_alv USING go_alv_r.
  ENDIF.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Form GET_DATA
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM get_data .
*  SELECT * FROM SFLIGHT INTO TABLE gt_flight UP TO 30 ROWS WHERE CARRID = PA_CAR.
  SELECT * FROM SPFLI INTO TABLE gt_spfli UP TO 20 ROWS WHERE CARRID = PA_CAR.
ENDFORM.
*&---------------------------------------------------------------------*
*& Module STATUS_0100 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE status_0100 OUTPUT.
 SET PF-STATUS 'S100'.
 SET TITLEBAR 'T100'.
ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0100 INPUT.
  CASE OK_CODE.
    WHEN 'BACK'.
     LEAVE TO SCREEN 0.
    WHEN OTHERS.
  ENDCASE.
ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  EXIT  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exit INPUT.
  CASE OK_CODE.
    WHEN 'EXIT'.
      LEAVE TO SCREEN 0.
    WHEN 'CANCEL'.
      LEAVE PROGRAM.
    WHEN OTHERS.
  ENDCASE.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Form refresh_alv
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> GO_ALV_L
*&---------------------------------------------------------------------*
FORM refresh_alv  USING   p_alv TYPE REF TO cl_gui_alv_grid.
    CALL METHOD p_alv->refresh_table_display
      EXCEPTIONS
        finished       = 1
        others         = 2.
    IF sy-subrc <> 0.
      MESSAGE 'Refresh 작업 중 오류 발생' TYPE 'E'.
    ENDIF.
ENDFORM.
