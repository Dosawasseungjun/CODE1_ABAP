*&---------------------------------------------------------------------*
*& Include          ZPROGB30_0036_C01
*&---------------------------------------------------------------------*

CLASS lcl_vehicle DEFINITION.
  PUBLIC SECTION. "외부에서 접근 가능
    DATA: gv_data(2) TYPE C VALUE 'OK'.
    CLASS-DATA : gv_cdata(2) TYPE C VALUE 'HI'.
    METHODS: set_attribute IMPORTING iv_make TYPE s_make iv_model TYPE s_model,
             display_attributes,
             constructor IMPORTING iv_make TYPE s_make iv_model TYPE s_model EXCEPTIONS wrong_planetype.
    CLASS-METHODS: display_global_vechicles,  "static
                   add_vehicldes IMPORTING lv_num TYPE I
                                 RETURNING VALUE(rv_veh) TYPE I,
                   class_constructor.
  PRIVATE SECTION. " 외부에서 접근이 불가능
    DATA: mv_make TYPE s_make,
          mv_model TYPE s_model.
    CLASS-DATA: gv_vehicles TYPE I.
ENDCLASS.

CLASS lcl_vehicle IMPLEMENTATION.
  METHOD constructor.
    mv_make = iv_make. "class 내부니까 private 변수에 직접 접근이 가능
    mv_model = iv_model.

    gv_vehicles = gv_vehicles + 1.
  ENDMETHOD.

  METHOD class_constructor.
    gv_vehicles = 100.
    BREAK-POINT.
  ENDMETHOD.

  METHOD set_attribute.  "instance method
    mv_make = iv_make. "class 내부니까 private 변수에 직접 접근이 가능
    mv_model = iv_model.

    gv_vehicles = gv_vehicles + 1.
  ENDMETHOD.

  METHOD display_attributes.
    WRITE:/ 'Make : ', mv_make,
          / 'Model : ' , mv_model.
  ENDMETHOD.

  METHOD display_global_vechicles. " static method
    WRITE:/ 'Number of vehicle :', gv_vehicles.
  ENDMETHOD.

  METHOD add_vehicldes.
    gv_vehicles = gv_vehicles + lv_num.
    rv_veh = gv_vehicles.
  ENDMETHOD.
ENDCLASS.

**********************************************************************

CLASS lcl_truck DEFINITION INHERITING FROM lcl_vehicle.
  PUBLIC SECTION.
    METHODS:
      display_attributes REDEFINITION,
      constructor IMPORTING iv_make TYPE s_make iv_model TYPE s_model iv_cargo TYPE s_plan_car
                  EXCEPTIONS wrong_planetype.

    PRIVATE SECTION.
      DATA: mv_cargo TYPE s_plan_car.

ENDCLASS.

CLASS lcl_truck IMPLEMENTATION.
  METHOD constructor.
    super->constructor( EXPORTING iv_make = iv_make iv_model = iv_model EXCEPTIONS wrong_planetype = 1 OTHERS = 2 ).
    IF sy-subrc <> 0.
      RAISE wrong_planetype.
    ELSE.
      mv_cargo = iv_cargo.
    ENDIF.
  ENDMETHOD.

  METHOD display_attributes.
    super->display_attributes( ).
    WRITE:/ 'Cargo : ', mv_cargo.
  ENDMETHOD.
ENDCLASS.

CLASS lcl_bus DEFINITION INHERITING FROM lcl_vehicle.
*  PUBLIC SECTION.
*    METHODS:
*      display_attributes REDEFINITION,
*      constructor IMPORTING iv_make TYPE s_make iv_model TYPE s_model iv_passengers TYPE s_plan_car .

*  PRIVATE SECTION.

ENDCLASS.

CLASS lcl_bus IMPLEMENTATION.

ENDCLASS.
