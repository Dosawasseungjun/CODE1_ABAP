*&---------------------------------------------------------------------*
*& Include          ZREADSFLIGHT_B30_TOP
*&---------------------------------------------------------------------*

PARAMETERS: pa_car TYPE s_carr_id,
            pa_con TYPE s_conn_id.

DATA: gt_flight TYPE TABLE OF sflight,
      go_docking TYPE REF TO cl_gui_docking_container,
      go_alv TYPE REF TO cl_gui_alv_grid,
      ok_code TYPE sy-ucomm.


START-OF-SELECTION.
  IMPORT
   crd TO pa_car
   cod TO pa_con
   FROM MEMORY ID 'CARCON'.

  CALL SCREEN 100.
