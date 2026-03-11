*&---------------------------------------------------------------------*
*& Include          ZABAPEXAM2_B30_C01
*&---------------------------------------------------------------------*

CLASS lcl_event_handler DEFINITION.
  PUBLIC SECTION.
    CLASS-METHODS:
      on_double_click FOR EVENT double_click
        OF cl_gui_alv_grid IMPORTING es_row_no sender.

ENDCLASS.

CLASS lcl_event_handler IMPLEMENTATION.
  METHOD on_double_click.
    IF sender = go_alv.
      READ TABLE gt_data INTO gs_data INDEX es_row_no-row_id.

      IF gs_data-status = 'B'.
        SELECT SINGLE *
          FROM ztmenu_b30
          INTO gs_menu
          WHERE carrid = gs_data-carrid
            AND connid = gs_data-connid
            AND fldate = gs_data-fldate
            AND bookid = gs_data-bookid
            AND reqdate = gs_data-reqdate.

        READ TABLE gt_menu_alv INTO gs_menu_alv WITH KEY carrid = gs_menu-carrid menunumber = gs_menu-menunumber.

        "에피타이저

        smenu-starter = gs_menu_alv-starter.
        input_01 = gs_menu_alv-appe_txt.


        " 메인메뉴
        smenu-maincourse = gs_menu_alv-maincourse.
        input_02 = gs_menu_alv-main_txt.

        " 디저트
        smenu-dessert = gs_menu_alv-dessert.
        input_03 = gs_menu_alv-dsrt_txt.

        CALL SCREEN 110 STARTING AT 5 5.
      ELSE.
        MESSAGE '현재 신청완료된 기내식이 없습니다.' TYPE 'I'.
      ENDIF.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
