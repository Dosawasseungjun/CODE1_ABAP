*&---------------------------------------------------------------------*
*& Report ZPROGB30_0026
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZPROGB30_0026.

DATA: gt_data TYPE TABLE OF ZV30DV_SFLIGHT,
      gs_data LIKE LINE OF gt_data.

SELECT *
  FROM zv30dv_sflight
  INTO TABLE gt_data.

IF sy-subrc = 0.
  cl_demo_output=>display( gt_data ).
ENDIF.
