*&---------------------------------------------------------------------*
*& Report YPROGB30_0018
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT YPROGB30_0020.

TYPE-POOLS: ICON.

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

START-OF-SELECTION.

DATA: go_airplane TYPE REF TO lcl_airplane.
DATA: gt_airplanes LIKE TABLE OF go_airplane.

lcl_airplane=>display_n_o_airplanes( ).

DO 10 TIMES.
  CREATE OBJECT go_airplane EXPORTING iv_name = sy-index && '번' iv_planetype = '747-400' EXCEPTIONS wrong_planetype = 1.
  IF sy-subrc = 0.
    APPEND go_airplane TO gt_airplanes.
  ENDIF.
ENDDO.

LOOP AT gt_airplanes INTO go_airplane.
  go_airplane->display_attributes( ).
ENDLOOP.

lcl_airplane=>display_n_o_airplanes( ).

DATA: lv_n_o_airplane TYPE I.
lv_n_o_airplane = lcl_airplane=>get_n_o_airplanes( ).

SKIP 2.
WRITE: / lv_n_o_airplane.
