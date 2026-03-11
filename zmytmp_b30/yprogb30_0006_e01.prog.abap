*&---------------------------------------------------------------------*
*& Include          YPROGB30_0006_E01
*&---------------------------------------------------------------------*

INITIALIZATION.
  so_car-sign = 'I'.
  so_car-option = 'BT'.
  so_car-low = 'AA'.
  so_car-high = 'QF'.
  APPEND so_car.
  CLEAR so_car.

  so_car-sign = 'E'.
  so_car-option = 'EQ'.
  so_car-low = 'LH'.
  APPEND so_car.
  CLEAR so_car.

AT SELECTION-SCREEN ON BLOCK subblk.
  IF pa_rad1 = 'X'.
    MESSAGE e003(ZMCB30).
  ENDIF.
