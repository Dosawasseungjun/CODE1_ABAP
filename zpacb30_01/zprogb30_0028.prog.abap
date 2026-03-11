*&---------------------------------------------------------------------*
*& Report ZPROGB30_0028
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZPROGB30_0028.

DATA: ok_code TYPE sy-ucomm,
      gs_flight TYPE sflight,
      gt_flight TYPE TABLE OF sflight.

" COntainer 참조변수 생성 (아직 객체 생성되기 전)
DATA: go_cont TYPE REF TO cl_gui_custom_container,
      go_alv TYPE REF TO cl_gui_alv_grid.

PARAMETERS: pa_car TYPE sflight-carrid.

SELECT-OPTIONS: so_con FOR gs_flight-connid,
                so_fdt FOR gs_flight-fldate.

INCLUDE ZPROGB30_0028_O01. "PBO
INCLUDE ZPROGB30_0028_I01. "PAI
INCLUDE ZPROGB30_0028_F01. "Form

START-OF-SELECTION.
  PERFORM get_data.
  CALL SCREEN 100.
