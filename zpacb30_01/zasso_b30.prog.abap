*&---------------------------------------------------------------------*
*& Report ZASSO_B30
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZASSO_B30.

SELECT FROM zcdsscarr2_b30
  FIELDS carrid, carrname, " \_spfli-maxFlight, \_Text-Language
        \_Text[ MANY TO ONE WHERE Language = 'E' ]-CurrencyName
  INTO TABLE @DATA(gt_result).

IF sy-subrc = 0.
  cl_demo_output=>display( gt_result ).
ENDIF.
