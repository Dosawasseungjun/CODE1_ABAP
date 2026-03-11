*&---------------------------------------------------------------------*
*& Include          ZPGRADE_CL2T4_E01
*&---------------------------------------------------------------------*

INITIALIZATION.
  GET PARAMETER ID 'ZACC_TYPE' FIELD user_acc.
  " user_acc = 'M'.

AT SELECTION-SCREEN ON BLOCK blk.
  PERFORM get_grade_data.
  PERFORM get_class_data.
  PERFORM get_test_data.



START-OF-SELECTION.
  IF user_acc = 'M' OR user_acc = 'S'.
    CALL SCREEN 100.
  ELSE.
    MESSAGE i041(ZMC_CL2T4).
  ENDIF.
