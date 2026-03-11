*&---------------------------------------------------------------------*
*& Include          ZCUSCLASS_B30_E01
*&---------------------------------------------------------------------*

INITIALIZATION.

START-OF-SELECTION.
  SELECT *
    FROM zcdscusclass_b30
    INTO CORRESPONDING FIELDS OF TABLE @gt_data
    WHERE buspartnum < 30.

  PERFORM customize_data.
  CALL SCREEN 100.
