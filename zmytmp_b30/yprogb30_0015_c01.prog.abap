*&---------------------------------------------------------------------*
*& Include          YPROGB30_0015_C01
*&---------------------------------------------------------------------*

CLASS lcl_event_handler DEFINITION.
  PUBLIC SECTION.
    CLASS-METHODS: on_hotspot_click
      FOR EVENT hotspot_click OF cl_gui_alv_grid
      IMPORTING e_row_id sender.
ENDCLASS.

CLASS lcl_event_handler IMPLEMENTATION.
  METHOD on_hotspot_click.
    IF sender = go_alv.
      READ TABLE gt_data INTO gs_data INDEX e_row_id.
      SELECT *
        FROM sflight
        INTO TABLE gt_flight
        WHERE carrid = gs_data-carrid AND connid = gs_data-connid.
      CALL SCREEN 110 STARTING AT 5 5 ENDING AT 120 30.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
