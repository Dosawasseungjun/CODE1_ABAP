*&---------------------------------------------------------------------*
*& Include          ZPROGB30_0031_C01
*&---------------------------------------------------------------------*

CLASS lcl_event_handler DEFINITION.
  PUBLIC SECTION.
    CLASS-METHODS: on_double_click FOR EVENT double_click OF cl_gui_alv_grid IMPORTING sender e_row.
ENDCLASS.

CLASS lcl_event_handler IMPLEMENTATION.
  METHOD on_double_click.
    IF sender = go_alv_l.
      READ TABLE gt_spfli INTO gs_spfli INDEX e_row-index.
      SELECT *
        FROM sflight
        INTO TABLE gt_flight
        WHERE carrid = gs_spfli-carrid AND connid = gs_spfli-connid.

      PERFORM refresh_alv CHANGING go_alv_r.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
