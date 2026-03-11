*&---------------------------------------------------------------------*
*& Report YPROGB30_0018
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT YPROGB30_0021.

INCLUDE YPROGB30_0021_C01.

TYPE-POOLS: ICON.

**********************************************************************
START-OF-SELECTION.

"상속 예제
DATA: go_passenger TYPE REF TO lcl_passenger_plane,
      go_cargo TYPE REF TO lcl_cargo_plane.

lcl_passenger_plane=>display_n_o_airplanes( ).

CREATE OBJECT go_passenger EXPORTING iv_name = '1번 이름' iv_planetype = '747-400' iv_seats = 300
                           EXCEPTIONS wrong_planetype = 1 OTHERS = 2.

IF sy-subrc = 0.
  WRITE:/ 'go_passenger 잘 만들어짐'.
  SKIP 1.
  go_passenger->display_attributes( ).
ENDIF.

CREATE OBJECT go_cargo EXPORTING iv_name = '2번 이름' iv_planetype = '747-200F' iv_cargo = 30
                       EXCEPTIONS wrong_planetype = 1 OTHERS = 2.

IF sy-subrc = 0.
  WRITE:/ 'go_cargo 잘 만들어짐'.
  SKIP 1.
  go_cargo->display_attributes( ).
ENDIF.

lcl_airplane=>display_n_o_airplanes( ).

DATA: gv_test TYPE I.

gv_test = go_passenger->get_n_o_airplanes( ).
WRITE:/ '그래서 총 몇 대? : ', gv_test.

" UP CASTING  : 관련있는 애들은 이렇게 넣어버릴 수 있음
*DATA: go_binding TYPE REF TO lcl_airplane.
*
*go_binding = go_cargo.
*
*go_binding->display_attributes( ).
*go_binding->display_n_o_airplanes( ).
