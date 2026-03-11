*&---------------------------------------------------------------------*
*& Report D750AW_EXPR_T4
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zd750aw_b30.


CLASS lcl_flights DEFINITION.
  PUBLIC SECTION.
    TYPES: tt_range   TYPE RANGE OF sflight-carrid,
           tt_flights TYPE STANDARD TABLE OF sflight WITH NON-UNIQUE DEFAULT KEY.
    CLASS-METHODS get_flights IMPORTING it_range          TYPE tt_range
                              RETURNING VALUE(rt_flights) TYPE tt_flights.
ENDCLASS.

CLASS lcl_flights IMPLEMENTATION.
  METHOD get_flights.
    SELECT * FROM sflight INTO TABLE rt_flights WHERE carrid IN it_range.
  ENDMETHOD.
ENDCLASS.


PARAMETERS pa_car TYPE sflight-carrid.

*DATA: gt_range   TYPE lcl_flights=>tt_range,
*      gs_range   LIKE LINE OF gt_range,
*      gt_flights TYPE lcl_flights=>tt_flights,
*      go_alv     TYPE REF TO cl_salv_table.

DATA:gt_flights TYPE lcl_flights=>tt_flights.


START-OF-SELECTION.

*  gs_range = VALUE #(
*    sign = 'I'
*    option = 'EQ'
*    low = pa_car
*  ).
*
*  gt_range = VALUE #(
*    BASE gt_range
*    ( gs_range )
*  ).

*  APPEND gs_range TO gt_range.

  gt_flights = lcl_flights=>get_flights( VALUE #(
                                                  ( VALUE #(
                                                       sign = 'I'
                                                       option = 'EQ'
                                                       low = pa_car
                                                     )
                                                   )
                                                  )
                                        ).
  TRY.
  cl_salv_table=>factory(
    IMPORTING
      r_salv_table   = DATA(go_alv)
    CHANGING
      t_table        = gt_flights ).
  CATCH cx_salv_msg INTO DATA(lx_error).
  ENDTRY.

  go_alv->display( ).
