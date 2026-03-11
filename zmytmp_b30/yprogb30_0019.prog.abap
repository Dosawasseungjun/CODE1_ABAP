*&---------------------------------------------------------------------*
*& Report YPROGB30_0019
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT YPROGB30_0019.

TYPE-POOLS: ICON.

CLASS lcl_person DEFINITION.
  PUBLIC SECTION.
    CLASS-METHODS:
      set_attributes IMPORTING iv_name TYPE string iv_age TYPE I,
      display_attributes.

  PRIVATE SECTION.
    CLASS-DATA: mv_name TYPE string VALUE '홍길동',
          mv_age TYPE I VALUE 20.

ENDCLASS.

CLASS lcl_person IMPLEMENTATION.
  METHOD set_attributes.
    mv_name = iv_name.
    mv_age = iv_age.

  ENDMETHOD.

  METHOD display_attributes.
    WRITE: / icon_mail AS ICON,
           / '이름 : ', AT 28 mv_name,
           / '나이 : ', AT 20 mv_age.
  ENDMETHOD.

ENDCLASS.

START-OF-SELECTION.

lcl_person=>set_attributes( iv_name = '홍길동무' iv_age = 20 ).
lcl_person=>display_attributes( ).
