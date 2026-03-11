*&---------------------------------------------------------------------*
*& Include          ZPROGB30_0031_TOP
*&---------------------------------------------------------------------*

PARAMETERS: pa_car TYPE s_carr_id DEFAULT 'AA'.

DATA: gt_flight TYPE TABLE OF sflight,
      gt_spfli TYPE TABLE OF spfli,
      gs_spfli TYPE spfli,
      ok_code TYPE sy-ucomm,
      go_docking TYPE REF TO cl_gui_docking_container,
      go_splitter TYPE REF TO cl_gui_splitter_container,
      go_cont_l   TYPE REF TO cl_gui_container,
      go_cont_r   TYPE REF TO cl_gui_container,
      go_alv_l TYPE REF TO cl_gui_alv_grid,
      go_alv_r TYPE REF TO cl_gui_alv_grid.
