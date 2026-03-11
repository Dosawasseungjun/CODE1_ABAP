*&---------------------------------------------------------------------*
*& Include          YPROGB30_0015_TOP
*&---------------------------------------------------------------------*

DATA: BEGIN OF gs_data,
        carrid TYPE SPFLI-carrid,
        carrname TYPE scarr-carrname,
        connid TYPE spfli-connid,
        cityfrom TYPE spfli-cityfrom,
        cityto TYPE spfli-cityto,
        airpfrom TYPE spfli-airpfrom,
        airpto TYPE spfli-airpto,
      END OF gs_data,
      gt_data LIKE TABLE OF gs_data.

DATA: ok_code TYPE sy-ucomm,
      go_cont TYPE REF TO cl_gui_custom_container,
      go_alv TYPE REF TO cl_gui_alv_grid,
      go_cont2 TYPE REF TO cl_gui_custom_container,
      go_alv2 TYPE REF TO cl_gui_alv_grid,
      gs_layout TYPE lvc_s_layo,
      gs_fcat TYPE lvc_s_fcat,
      gt_fcat TYPE lvc_t_fcat.

DATA: gs_flight TYPE sflight,
      gt_flight LIKE TABLE OF gs_flight.

SELECTION-SCREEN BEGIN OF BLOCK blk1 WITH FRAME TITLE text-001.
  PARAMETERS: pa_car TYPE sflight-carrid DEFAULT 'AZ'.
  SELECT-OPTIONS: so_con FOR gs_data-connid.
SELECTION-SCREEN END OF BLOCK blk1.
