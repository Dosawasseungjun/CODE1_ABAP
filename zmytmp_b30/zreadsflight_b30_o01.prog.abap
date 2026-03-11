*&---------------------------------------------------------------------*
*& Include          ZREADSFLIGHT_B30_O01
*&---------------------------------------------------------------------*


*&---------------------------------------------------------------------*
*& Module STATUS_0100 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE status_0100 OUTPUT.
 SET PF-STATUS 'S100'.
 SET TITLEBAR 'T100'.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module INIT_ALV OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE init_alv OUTPUT.
  IF go_docking IS INITIAL.
    SELECT *
    FROM sflight
    INTO TABLE gt_flight
    WHERE carrid = pa_car
      AND connid = pa_con.

    CHECK sy-subrc = 0.
      CREATE OBJECT go_docking
        EXPORTING
          side = cl_gui_docking_container=>dock_at_bottom
          extension = 200
          repid = sy-repid
          dynnr = sy-dynnr.

      CREATE OBJECT go_alv EXPORTING i_parent = go_docking.


      CALL METHOD go_alv->set_table_for_first_display
        EXPORTING
          i_structure_name              = 'SFLIGHT'
        CHANGING
          it_outtab                     = gt_flight
*          it_fieldcatalog               =
        EXCEPTIONS
          invalid_parameter_combination = 1
          program_error                 = 2
          too_many_lines                = 3
          others                        = 4
              .
      IF sy-subrc <> 0.
        MESSAGE 'display 중 에러' TYPE 'E'.
      ENDIF.
  ELSE.
    CALL METHOD go_alv->refresh_table_display
      EXCEPTIONS
        finished       = 1
        others         = 2
            .
    IF sy-subrc <> 0.
      MESSAGE 'refresh 중 에러' TYPE 'E'.
    ENDIF.


  ENDIF.
ENDMODULE.
