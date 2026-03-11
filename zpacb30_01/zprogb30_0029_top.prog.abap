*&---------------------------------------------------------------------*
*& Include          ZPROGB30_0029_TOP
*&---------------------------------------------------------------------*
TABLES: sdyn_conn.

DATA: " gt_data TYPE TABLE OF sbook,
  " gs_data LIKE LINE OF gt_data,
  ok_code LIKE sy-ucomm,
  go_cont TYPE REF TO cl_gui_custom_container,
  go_alv  TYPE REF TO cl_gui_alv_grid.

TYPE-POOLS: col, icon.

DATA : BEGIN OF gs_data.
         INCLUDE TYPE sbook.
DATA: excp_fld         TYPE char1, "exception field
         col_fld          TYPE char4, "col_fld
         lt_scol          TYPE lvc_t_scol,
         cancelled_icon   TYPE icon-id,
         phone            TYPE scustom-telephone,
         display_bookings TYPE c LENGTH 10, " row마다 버튼을 보이게 하기 위함
         it_cell_style    TYPE lvc_t_styl, "버튼 스타일 등을 관리
       END OF gs_data.
DATA gt_data LIKE TABLE OF gs_data.
DATA ls_scol TYPE lvc_s_scol.

DATA: gs_variant    TYPE disvariant,
      gs_stable     TYPE lvc_s_stbl,  "stable
      gs_layout     TYPE lvc_s_layo,  "layout
      gt_sorter     TYPE lvc_t_sort,  "sorter
      gs_sorter     TYPE lvc_s_sort,
      gt_filter     TYPE lvc_t_filt,  "filter
      gs_filter     TYPE lvc_s_filt,
      gt_uifunc     TYPE ui_functions,
      gt_fcat       TYPE lvc_t_fcat,
      gs_fcat       TYPE lvc_s_fcat,
      gs_cell_style TYPE lvc_s_styl.


SELECTION-SCREEN BEGIN OF BLOCK blk1 WITH FRAME.
  SELECT-OPTIONS: so_car FOR gs_data-carrid,
                  so_con FOR gs_data-connid,
                  so_fdt FOR gs_data-fldate.
SELECTION-SCREEN END OF BLOCK blk1.

SELECTION-SCREEN BEGIN OF SCREEN 1100 AS SUBSCREEN.
  SELECT-OPTIONS: so_car2 FOR gs_data-carrid,
                  so_con2 FOR gs_data-connid.
SELECTION-SCREEN END OF SCREEN 1100.

INITIALIZATION.
  PERFORM set_options.

  gs_variant-report = sy-cprog.
  gs_variant-username = sy-uname.
  gs_variant-handle = 'MAIN'.
  " handle : 하나의 화면에 여러개의 ALV가 있는 경우 각 ALV마다 구분자가 필요하므로 구분자 지정해줌.


START-OF-SELECTION.
  PERFORM get_data.
  CALL SCREEN 100.
