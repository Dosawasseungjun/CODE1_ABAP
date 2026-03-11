*&---------------------------------------------------------------------*
*& Include          YPROGB30_0009_TOP
*&---------------------------------------------------------------------*

DATA : gs_flight TYPE sflight,
       gt_flight TYPE TABLE OF sflight,
       ok_code TYPE sy-ucomm.

DATA: go_alv_grid TYPE REF TO cl_gui_alv_grid,
      go_container TYPE REF TO cl_gui_custom_container.

SELECT-OPTIONS: so_car FOR gs_flight-carrid,
                so_con FOR gs_flight-connid.
