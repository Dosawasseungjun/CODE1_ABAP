*&---------------------------------------------------------------------*
*& Include          YPROGB30_0013_TOP
*&---------------------------------------------------------------------*
TYPE-POOLS: ICON.

DATA: ok_code TYPE sy-ucomm,
      gs_layout TYPE lvc_s_layo,
      gs_fcat TYPE lvc_s_fcat,
      gt_fcat TYPE lvc_t_fcat,
      go_cont TYPE REF TO cl_gui_custom_container,
      go_alv TYPE REF TO cl_gui_alv_grid,
      gt_sorter TYPE lvc_t_sort,
      gs_sorter TYPE lvc_s_sort.

DATA: BEGIN OF gs_data.
        INCLUDE TYPE zscarrflight_b30.
        DATA: excp_fld TYPE CHAR1,
              col_fld TYPE CHAR4,
              lt_scol TYPE lvc_t_scol,
              bookid TYPE sbook-bookid,
              my_class TYPE sbook-class,
              seatsrem TYPE sflight-seatsmax,
      END OF gs_data,
      gt_data LIKE TABLE OF gs_data.
DATA : ls_scol TYPE lvc_s_col.

SELECTION-SCREEN BEGIN OF BLOCK blk1 WITH FRAME TITLE text-001.
  SELECT-OPTIONS: so_car FOR gs_data-carrid,
        so_con FOR gs_data-connid,
        so_fdt FOR gs_data-fldate.
SELECTION-SCREEN END OF BLOCK blk1.
