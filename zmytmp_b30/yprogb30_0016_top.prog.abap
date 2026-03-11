*&---------------------------------------------------------------------*
*& Include          YPROGB30_0016_TOP
*&---------------------------------------------------------------------*

TABLES: ZTMYCARRIER_B30.

DATA: gt_data TYPE TABLE OF ZTMYCARRIER_B30,
      gs_data LIKE LINE OF gt_data,
      ok_code TYPE sy-ucomm,
      go_cont TYPE REF TO cl_gui_custom_container,
      go_alv TYPE REF TO cl_gui_alv_grid,
      gs_layout TYPE lvc_s_layo,
      gt_fcat TYPE lvc_t_fcat,
      gs_fcat TYPE lvc_s_fcat,
      gv_flag TYPE xfeld.
