*&---------------------------------------------------------------------*
*& Include          YPROGB30_0009_TOP
*&---------------------------------------------------------------------*
TYPE-POOLS: ICON.

DATA : "gs_flight TYPE BC400_S_FLIGHT,
       "gt_flight LIKE TABLE OF gs_flight,
       ok_code TYPE sy-ucomm.

DATA : BEGIN OF gs_flight.
        INCLUDE TYPE SFLIGHT.
        DATA: excp_fld TYPE CHAR1,
              col_fld TYPE CHAR4,
              lt_scol TYPE lvc_t_scol,
              changes_possible TYPE ICON-ID,
       END OF gs_flight.
DATA gt_flight LIKE TABLE OF gs_flight.
DATA ls_scol TYPE lvc_s_scol.

DATA: go_alv_grid TYPE REF TO cl_gui_alv_grid,
      go_container TYPE REF TO cl_gui_custom_container.

DATA: gv_varaint TYPE disvariant,
      gs_stable TYPE lvc_s_stbl,
      gs_layout TYPE lvc_s_layo,
      gs_fcat TYPE lvc_s_fcat,
      gt_fcat TYPE lvc_t_fcat.

SELECT-OPTIONS: so_car FOR gs_flight-carrid,
                so_con FOR gs_flight-connid.

SELECTION-SCREEN SKIP 2.

PARAMETERS: pa_lv TYPE disvariant-variant.
