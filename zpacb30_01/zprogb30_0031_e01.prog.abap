*&---------------------------------------------------------------------*
*& Include          ZPROGB30_0031_E01
*&---------------------------------------------------------------------*

START-OF-SELECTION.
  SELECT *
    FROM spfli
    INTO TABLE gt_spfli
    UP TO 30 ROWS
    WHERE carrid = pa_car.
  CLEAR gt_flight.
  CALL SCREEN 100.
