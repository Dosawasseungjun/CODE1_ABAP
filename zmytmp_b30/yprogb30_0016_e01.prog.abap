*&---------------------------------------------------------------------*
*& Include          YPROGB30_0016_E01
*&---------------------------------------------------------------------*

INITIALIZATION.


START-OF-SELECTION.
  SELECT *
    FROM ZTMYCARRIER_B30
    INTO TABLE gt_data
    ORDER BY carrid connid.
  CALL SCREEN 100.
