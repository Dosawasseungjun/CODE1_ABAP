*&---------------------------------------------------------------------*
*& Include          YPROGB30_0021_C01
*&---------------------------------------------------------------------*

CLASS lcl_airplane DEFINITION.
  PUBLIC SECTION.
    METHODS:
      display_attributes,
      constructor IMPORTING iv_name TYPE string iv_planetype TYPE saplane-planetype EXCEPTIONS wrong_planetype.
    CLASS-METHODS:
      display_n_o_airplanes,
      get_n_o_airplanes RETURNING VALUE(rv_count) TYPE I,
      class_constructor.

  PRIVATE SECTION.
    DATA: mv_name TYPE string,
          mv_planetype TYPE saplane-planetype,
          mv_weight TYPE saplane-weight,
          mv_tankcap TYPE saplane-tankcap.
    CLASS-DATA: gv_n_o_airplanes TYPE I,
                gt_planetypes TYPE ty_planetypes.
    CLASS-METHODS: get_techinical_attributes IMPORTING iv_planetype TYPE saplane-planetype
                                             EXPORTING ev_weight TYPE saplane-weight ev_tankcap TYPE saplane-tankcap
                                             EXCEPTIONS no_data.
ENDCLASS.

CLASS lcl_airplane IMPLEMENTATION.
  METHOD constructor.
    mv_name = iv_name.
    mv_planetype = iv_planetype.

    get_techinical_attributes( EXPORTING iv_planetype = iv_planetype
                               IMPORTING ev_weight = mv_weight ev_tankcap = mv_tankcap
                               EXCEPTIONS no_data = 1 ).

    IF sy-subrc <> 0.
      RAISE wrong_planetype.
    ELSE.
      gv_n_o_airplanes = gv_n_o_airplanes + 1.
    ENDIF.
  ENDMETHOD.

  METHOD class_constructor.
    SELECT *
      FROM saplane
      INTO TABLE gt_planetypes.
  ENDMETHOD.

  METHOD display_attributes.
    WRITE: / icon_ws_plane AS ICON,
           / 'Name : ', AT 20 mv_name,
           / 'Planetype : ', AT 20 mv_planetype,
           / 'Weight : ', AT 20 mv_weight,
           / 'Tankcap : ', AT 20 mv_tankcap.
  ENDMETHOD.

  METHOD display_n_o_airplanes.
    WRITE:/ 'Number of airplanes : ' , gv_n_o_airplanes.
  ENDMETHOD.

  METHOD get_n_o_airplanes.
    rv_count = gv_n_o_airplanes.
  ENDMETHOD.

  METHOD get_techinical_attributes.
    DATA: ls_data TYPE saplane.

    READ TABLE gt_planetypes INTO ls_data WITH TABLE KEY planetype = iv_planetype.

    IF sy-subrc <> 0.
      RAISE no_data.
    ELSE.
      ev_weight = ls_data-weight.
      ev_tankcap = ls_data-tankcap.
    ENDIF.
  ENDMETHOD.
ENDCLASS.


**********************************************************************

CLASS lcl_passenger_plane DEFINITION INHERITING FROM lcl_airplane.
  PUBLIC SECTION.
    METHODS:
      constructor IMPORTING iv_name TYPE string iv_planetype TYPE saplane-planetype iv_seats TYPE saplane-seatsmax
                  EXCEPTIONS wrong_planetype,
      display_attributes REDEFINITION.

  PRIVATE SECTION.
    DATA: mv_seats TYPE saplane-seatsmax.
ENDCLASS.

CLASS lcl_passenger_plane IMPLEMENTATION.
  METHOD constructor.
    super->constructor( EXPORTING iv_name = iv_name iv_planetype = iv_planetype EXCEPTIONS wrong_planetype = 1 OTHERS = 2 ).
    mv_seats = iv_seats.
  ENDMETHOD.

  METHOD display_attributes.
    super->display_attributes( ).
    WRITE: / 'Seats : ', AT 25 mv_seats.
  ENDMETHOD.
ENDCLASS.

**********************************************************************

CLASS lcl_cargo_plane DEFINITION INHERITING FROM lcl_airplane.
  PUBLIC SECTION.
    METHODS:
      constructor IMPORTING iv_name TYPE string iv_planetype TYPE saplane-planetype iv_cargo TYPE scplane-cargomax
                  EXCEPTIONS wrong_planetype,
      display_attributes REDEFINITION.
  PRIVATE SECTION.
    DATA: mv_cargo TYPE scplane-cargomax.
ENDCLASS.

CLASS lcl_cargo_plane IMPLEMENTATION.
  METHOD constructor.
    super->constructor( EXPORTING iv_name = iv_name iv_planetype = iv_planetype EXCEPTIONS wrong_planetype = 1 OTHERS = 2 ).
    mv_cargo = iv_cargo.
  ENDMETHOD.

  METHOD display_attributes.
    super->display_attributes( ).
    WRITE: / 'Cargos : ', AT 25 mv_cargo.
  ENDMETHOD.
ENDCLASS.
