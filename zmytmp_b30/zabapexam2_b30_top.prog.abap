*&---------------------------------------------------------------------*
*& Include          ZABAPEXAM2_B30_TOP
*&---------------------------------------------------------------------*

TABLES: smenu.

DATA: ok_code TYPE sy-ucomm.

DATA: BEGIN OF gs_data.
        INCLUDE TYPE sbook.
        DATA: name LIKE scustom-name,
              carrname TYPE scarr-carrname,
              status TYPE ztmenu_b30-status,
              status_text TYPE string,
              reqdate TYPE ztmenu_b30-reqdate,
      END OF gs_data,
      gt_data LIKE TABLE OF gs_data,
      gs_menu TYPE ztmenu_b30,
      gt_menu LIKE TABLE OF gs_menu,
      gs_screen_data LIKE gs_data,
      input01 TYPE string,
      input02 TYPE string,
      BEGIN OF gs_menu_alv.
        INCLUDE TYPE smenu.
        DATA: carrname TYPE scarr-carrname,
              appe_txt TYPE smealt-text,
              main_txt TYPE smealt-text,
              dsrt_txt TYPE smealt-text,
      END OF gs_menu_alv,
      gt_menu_alv LIKE TABLE OF gs_menu_alv,
      input_01 TYPE string,
      input_02 TYPE string,
      input_03 TYPE string,
      gs_now_screen LIKE gs_data.

" alv관련 변수
DATA: go_cont TYPE REF TO cl_gui_custom_container,
      go_alv TYPE REF TO cl_gui_alv_grid,
      gs_layout TYPE lvc_s_layo,
      gt_fcat TYPE lvc_t_fcat,
      gs_fcat TYPE lvc_s_fcat.

" docking 관련
DATA: go_docking TYPE REF TO cl_gui_docking_container,
      go_alv_doc TYPE REF TO cl_gui_alv_grid,
      gs_layout_doc TYPE lvc_s_layo,
      gs_fcat_doc TYPE lvc_s_fcat,
      gt_fcat_doc TYPE lvc_t_fcat.

**********************************************************************

SELECTION-SCREEN BEGIN OF BLOCK blk1 WITH FRAME.
  PARAMETERS: pa_car LIKE gs_data-carrid.
  SELECT-OPTIONS: so_con FOR gs_data-connid,
                  so_fdt FOR gs_data-fldate.
SELECTION-SCREEN END OF BLOCK blk1.
