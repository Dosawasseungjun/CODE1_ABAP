*&---------------------------------------------------------------------*
*& Report ZPROGB30_0036
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZPROGB30_0036.

INCLUDE ZPROGB30_0036_C01.

START-OF-SELECTION.

*DATA: go_vehicle1 TYPE REF TO lcl_vehicle, "참조변수 만들기
*      go_vehicle2 LIKE go_vehicle1,
*      go_vehicle3 LIKE go_vehicle1.
*
*DATA: gt_vehicles TYPE TABLE OF REF TO lcl_vehicle.
*
*CREATE OBJECT go_vehicle1. "여기서 instance 실체가 만들어짐
*go_vehicle2 = go_vehicle1. " 같은 주소를 가리키는 reference
*
*CREATE OBJECT go_vehicle3. " 다른 주소를 가리키는 인스턴스가 됨
*
*CALL METHOD go_vehicle1->set_attribute
*  EXPORTING iv_make = 'didl'
*            iv_model = 'Tmfprldi'.
*
*APPEND go_vehicle1 TO gt_vehicles. "Append이후 내용 바꿔도 잘 적용됨 reference 개념인듯
*
*CALL METHOD go_vehicle1->display_attributes.
*CALL METHOD go_vehicle1->display_global_vechicles.
*
*CALL METHOD go_vehicle2->set_attribute
*  EXPORTING iv_make = '바꿔버리기~'
*            iv_model = '모델도~'.
*
*CALL METHOD go_vehicle3->set_attribute
*  EXPORTING iv_make = 'third'
*            iv_model = 'thirdmodel'.
*
*APPEND go_vehicle3 TO gt_vehicles.
*
*CALL METHOD go_vehicle1->display_attributes.
*CALL METHOD go_vehicle1->display_global_vechicles.
*
* 신문법 그리고 1-based
*gt_vehicles[ 1 ]->display_attributes( ).
*gt_vehicles[ 2 ]->display_attributes( ).

**********************************************************************

DATA: go_vehicle TYPE REF TO lcl_vehicle.
DATA: gt_vehicle LIKE TABLE OF go_vehicle.

CREATE OBJECT go_vehicle EXPORTING iv_make = '똥' iv_model = '똥모델' EXCEPTIONS wrong_planetype = 1.
*CALL METHOD go_vehicle->set_attribute
*  EXPORTING iv_make = '1번' iv_model = '1번모델'.
APPEND go_vehicle TO gt_vehicle.

CREATE OBJECT go_vehicle  EXPORTING iv_make = '바보' iv_model = '바보모델'  EXCEPTIONS wrong_planetype = 1.
*CALL METHOD go_vehicle->set_attribute
*  EXPORTING iv_make = '2번' iv_model = '2번모델'.
APPEND go_vehicle TO gt_vehicle.

gt_vehicle[ 2 ]->display_attributes( ).

**********************************************************************
" -> 와  =>
WRITE:/ go_vehicle->gv_data,
      / go_vehicle->gv_cdata,
      / lcl_vehicle=>gv_cdata.

**********************************************************************
" return

DATA: gv_vehicle TYPE I.
" 사용법 1
gv_vehicle = lcl_vehicle=>add_vehicldes( lv_num = 100 ).
" 사용법 2
lcl_vehicle=>add_vehicldes(
  EXPORTING lv_num = 100
  RECEIVING rv_veh = gv_vehicle
  ).
WRITE:/ gv_vehicle.

**********************************************************************

DATA: go_truck TYPE REF TO lcl_truck.

" 자식 클래스의 객체 생성
CREATE OBJECT go_truck EXPORTING iv_make = 'BMW' iv_model = '111E' iv_cargo = '100'  EXCEPTIONS wrong_planetype = 1 OTHERS = 2.

go_truck->display_attributes( ).
