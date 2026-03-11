*&---------------------------------------------------------------------*
*& Include          YMEMW3B30_TOP
*&---------------------------------------------------------------------*

DATA: BEGIN OF gs_num,
        num TYPE int4,
        is_prime TYPE i,
        col_fld TYPE CHAR4,
      END OF gs_num.

DATA: gt_num LIKE TABLE OF gs_num,
      gs_layout TYPE lvc_s_layo,
      ok_code TYPE sy-ucomm,
      go_cont TYPE REF TO cl_gui_custom_container,
      go_alv TYPE REF TO cl_gui_alv_grid,
      gs_fcat TYPE lvc_s_fcat,
      gt_fcat TYPE lvc_t_fcat.

SELECTION-SCREEN BEGIN OF BLOCK blk1 WITH FRAME TITLE text-001.
  SELECT-OPTIONS: so_num FOR gs_num-num.
SELECTION-SCREEN END OF BLOCK blk1.
