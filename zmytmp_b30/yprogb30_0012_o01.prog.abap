*&---------------------------------------------------------------------*
*& Include          YPROGB30_0009_O01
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
*& Module CLEAR_OK_CODE OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE clear_ok_code OUTPUT.
CLEAR ok_code.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module CREATE_AND_TRANSFER OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE create_and_transfer OUTPUT.
  IF go_container IS INITIAL.
    CREATE OBJECT go_container
      EXPORTING
        container_name = 'AREA'
      EXCEPTIONS
        others = 1.
    IF sy-subrc <> 0.
      MESSAGE a010(bc405_408).
    ENDIF.

    CREATE OBJECT go_alv_grid
      EXPORTING
        i_parent = go_container
      EXCEPTIONS
        others = 1.
    IF sy-subrc <> 0.
      MESSAGE a010(bc405_408).
    ENDIF.

    gv_varaint-report = sy-cprog.
    gv_varaint-username = sy-uname.
    gv_varaint-handle = 'MAIN'.
    gv_varaint-variant = pa_lv.

    PERFORM set_layout.
    PERFORM set_fieldcat.
    go_alv_grid->set_table_for_first_display(
      EXPORTING
        i_structure_name = 'SFLIGHT'
        is_variant       = gv_varaint
        i_save           = 'A'
        is_layout        = gs_layout
      CHANGING
        it_outtab = gt_flight
        it_fieldcatalog = gt_fcat
      EXCEPTIONS
        OTHERS = 1 ).
    IF sy-subrc <> 0.
      MESSAGE a010(bc405_408).
    ENDIF.

    ELSE.
      CALL METHOD go_alv_grid->refresh_table_display
        EXCEPTIONS
          finished       = 1
          others         = 2
              .
      IF sy-subrc <> 0.
        MESSAGE a010(bc405_408).
      ENDIF.

  ENDIF.
ENDMODULE.
