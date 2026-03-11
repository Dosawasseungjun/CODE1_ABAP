*&---------------------------------------------------------------------*
*& Report YPROGB30_0018
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT YPROGB30_0022.

INCLUDE YPROGB30_0022_C01.
*INCLUDE YPROGB30_0021_C01.

TYPE-POOLS: ICON.

**********************************************************************
START-OF-SELECTION.

"상속 예제 - upcasting
DATA: go_passenger TYPE REF TO lcl_passenger_plane,
      go_cargo TYPE REF TO lcl_cargo_plane,
      go_airplane TYPE REF TO lcl_airplane,
      gt_airplanes LIKE TABLE OF go_airplane.

lcl_passenger_plane=>display_n_o_airplanes( ).

CREATE OBJECT go_passenger EXPORTING iv_name = '1번 이름' iv_planetype = '747-400' iv_seats = 300
                           EXCEPTIONS wrong_planetype = 1 OTHERS = 2.

IF sy-subrc = 0.
  APPEND go_passenger TO gt_airplanes.
ENDIF.

CREATE OBJECT go_cargo EXPORTING iv_name = '2번 이름' iv_planetype = '747-200F' iv_cargo = 30
                       EXCEPTIONS wrong_planetype = 1 OTHERS = 2.

IF sy-subrc = 0.
  APPEND go_cargo TO gt_airplanes.
ENDIF.

LOOP AT gt_airplanes INTO go_airplane.
  go_airplane->display_attributes( ).
ENDLOOP.

lcl_airplane=>display_n_o_airplanes( ).
