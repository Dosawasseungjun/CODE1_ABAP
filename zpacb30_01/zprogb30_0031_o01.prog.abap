*&---------------------------------------------------------------------*
*& Include          ZPROGB30_0031_O01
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
*& Module DOCKING_ALV OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE docking_alv OUTPUT.
IF go_docking IS INITIAL.
  CREATE OBJECT go_docking
    EXPORTING
      side =  cl_gui_docking_container=>dock_at_bottom
      extension = 300
      repid  = sy-repid
      dynnr = sy-dynnr.

  CREATE OBJECT go_splitter
    EXPORTING
      parent = go_docking
      rows = 1
      columns = 2.

  CALL METHOD go_splitter->get_container
    EXPORTING
      row       = 1
      column    = 1
    RECEIVING
      container = go_cont_l
      .
  CALL METHOD go_splitter->get_container
    EXPORTING
      row       = 1
      column    = 2
    RECEIVING
      container = go_cont_r
      .

 CREATE OBJECT go_alv_l
   EXPORTING
     i_parent = go_cont_l.
 CREATE OBJECT go_alv_r
   EXPORTING
     i_parent = go_cont_r.

 SET HANDLER lcl_event_handler=>on_double_click FOR go_alv_l.

  CALL METHOD go_alv_l->set_table_for_first_display
    EXPORTING
      i_structure_name              =  'SPFLI'
*      is_layout
    CHANGING
      it_outtab                     = gt_spfli
*      it_fieldcatalog               =
    EXCEPTIONS
      invalid_parameter_combination = 1
      program_error                 = 2
      too_many_lines                = 3
      others                        = 4
          .

  CALL METHOD go_alv_r->set_table_for_first_display
    EXPORTING
      i_structure_name              =  'SFLIGHT'
*      is_layout
    CHANGING
      it_outtab                     = gt_flight
*      it_fieldcatalog               =
    EXCEPTIONS
      invalid_parameter_combination = 1
      program_error                 = 2
      too_many_lines                = 3
      others                        = 4
          .
  IF sy-subrc <> 0.
    MESSAGE '데이터 조회 중 오류 발생' TYPE 'E'.
  ENDIF.
ELSE.
  PERFORM refresh_alv CHANGING go_alv_l.
  PERFORM refresh_alv CHANGING go_alv_r.

ENDIF.
ENDMODULE.
