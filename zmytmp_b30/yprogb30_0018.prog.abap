*&---------------------------------------------------------------------*
*& Report YPROGB30_0018
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT YPROGB30_0018.

TYPE-POOLS: ICON.

CLASS lcl_airplane DEFINITION.
  PUBLIC SECTION.
    METHODS:
      set_attributes IMPORTING iv_name TYPE string iv_planetype TYPE saplane-planetype,
      display_attributes.
    CLASS-METHODS:
      display_n_o_airplanes.

  PRIVATE SECTION.
    DATA: mv_name TYPE string,
          mv_planetype TYPE saplane-planetype.
    CLASS-DATA: gv_n_o_airplanes TYPE I.
ENDCLASS.

CLASS lcl_airplane IMPLEMENTATION.
  METHOD set_attributes.
    mv_name = iv_name.
    mv_planetype = iv_planetype.

    gv_n_o_airplanes = gv_n_o_airplanes + 1.
  ENDMETHOD.

  METHOD display_attributes.
    WRITE: / icon_ws_plane AS ICON,
           / 'Name : ', AT 20 mv_name,
           / 'Planetype : ', AT 20 mv_planetype.
  ENDMETHOD.

  METHOD display_n_o_airplanes.
    WRITE:/ 'Number of airplanes : ' , gv_n_o_airplanes.
  ENDMETHOD.
ENDCLASS.

START-OF-SELECTION.

DATA: go_airplane TYPE REF TO lcl_airplane.
DATA: gt_airplanes LIKE TABLE OF go_airplane.

*CREATE OBJECT go_airplane.
*CALL METHOD go_airplane->set_attributes
*  EXPORTING iv_name = '1번' iv_planetype = '1번플탑'.
*APPEND go_airplane TO gt_airplanes.
*
*CREATE OBJECT go_airplane.
*CALL METHOD go_airplane->set_attributes
*  EXPORTING iv_name = '2번' iv_planetype = '2번플탑'.
*APPEND go_airplane TO gt_airplanes.
*
*CREATE OBJECT go_airplane.
*CALL METHOD go_airplane->set_attributes
*  EXPORTING iv_name = '3번' iv_planetype = '3번플탑'.
*APPEND go_airplane TO gt_airplanes.

DO 3 TIMES.
  CREATE OBJECT go_airplane.
  DATA: lv_name TYPE string,
        lv_planetype TYPE saplane-planetype.
*  lv_name = sy-index && '번'.
*  lv_planetype = sy-index && '번모델'.
  go_airplane->set_attributes( EXPORTING iv_name = sy-index && '번' iv_planetype = sy-index && '번모델' ).
  APPEND go_airplane TO gt_airplanes.
ENDDO.

DO 3 TIMES.
  gt_airplanes[ sy-index ]->display_attributes( ).
ENDDO.

CALL METHOD go_airplane->display_n_o_airplanes. " instance method 호출
lcl_airplane=>display_n_o_airplanes( ). " static method 호출
