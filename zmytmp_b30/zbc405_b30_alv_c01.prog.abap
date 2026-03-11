*&---------------------------------------------------------------------*
*& Include          YPROGB30_0015_C01
*&---------------------------------------------------------------------*

CLASS lcl_event_handler DEFINITION.
  PUBLIC SECTION.
    CLASS-METHODS: on_hotspot_click
      FOR EVENT hotspot_click OF cl_gui_alv_grid
      IMPORTING e_row_id sender,
        on_toolbar FOR EVENT toolbar OF cl_gui_alv_grid
          IMPORTING e_object,
        on_user_command FOR EVENT user_command OF cl_gui_alv_grid
          IMPORTING e_ucomm.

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

  METHOD on_toolbar.
    DATA ls_button TYPE stb_button.
    ls_button-butn_type = 3.
    INSERT ls_button INTO TABLE e_object->mt_toolbar.

    CLEAR ls_button.
    ls_button-function = 'PERCENTAGE'.
    ls_button-icon = icon_abap.
    ls_button-quickinfo = 'Total economy utilization'.
    ls_button-butn_type = 0.
    ls_button-text = '% total'.
    INSERT ls_button INTO TABLE e_object->mt_toolbar.

    CLEAR ls_button.
    ls_button-function = 'PERCENTAGE_MARKED'.
    ls_button-icon = icon_activate.
    ls_button-quickinfo = 'Economy utilization(marked flights)'.
    ls_button-butn_type = 0.
    ls_button-text = '% marked'.
    INSERT ls_button INTO TABLE e_object->mt_toolbar.
  ENDMETHOD.

  METHOD on_user_command.
    CASE e_ucomm.
      WHEN 'PERCENTAGE'.
        PERFORM get_total_percent.
      WHEN 'PERCENTAGE_MARKED'.
        PERFORM get_marked_percent.
      WHEN OTHERS.
    ENDCASE.
  ENDMETHOD.
ENDCLASS.
