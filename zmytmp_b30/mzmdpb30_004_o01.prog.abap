*&---------------------------------------------------------------------*
*& Include          MZMDPB30_004_O01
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
*& Module SET_ICON OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE set_icon OUTPUT.
  IF icon_name IS NOT INITIAL.
    CALL FUNCTION 'ICON_CREATE'
      EXPORTING
        name                        = icon_name
     IMPORTING
       RESULT                      = icon01
     EXCEPTIONS
       ICON_NOT_FOUND              = 1
       OUTPUTFIELD_TOO_SHORT       = 2
       OTHERS                      = 3
              .
    IF sy-subrc <> 0.
      MESSAGE 'ERROR' TYPE 'E'.
    ENDIF.
  ENDIF.

ENDMODULE.
