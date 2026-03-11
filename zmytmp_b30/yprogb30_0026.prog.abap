REPORT yprogb30_0026.


CLASS lcl_flights DEFINITION.
  PUBLIC SECTION.
    TYPES tt_flights TYPE STANDARD TABLE OF sflight WITH NON-UNIQUE KEY carrid connid fldate.
    CLASS-METHODS get_flights IMPORTING iv_carrid      TYPE sflight-carrid
                                        iv_connid      TYPE sflight-connid
                              RETURNING VALUE(rt_list) TYPE d75aw_t_flights.
  PRIVATE SECTION.
    CLASS-METHODS read_flights IMPORTING iv_carrid         TYPE sflight-carrid
                                         iv_connid         TYPE sflight-connid
                               RETURNING VALUE(rt_flights) TYPE tt_flights.

ENDCLASS.


CLASS lcl_flights IMPLEMENTATION.
  METHOD get_flights.
    DATA: ls_result LIKE LINE OF rt_list.
    DATA(lt_flights) = read_flights( iv_carrid = iv_carrid iv_connid = iv_connid ).
    LOOP AT lt_flights ASSIGNING FIELD-SYMBOL(<line>).
      MOVE-CORRESPONDING <line> TO ls_result.
      TRY.
          ls_result-percentage = ls_result-seatsocc / ls_result-seatsmax * 100.
          APPEND ls_result TO rt_list.
        CATCH cx_sy_zerodivide INTO DATA(lx_error).
*       Some suitable error processing here
      ENDTRY.
    ENDLOOP.
  ENDMETHOD.

  METHOD read_flights.
    SELECT * FROM sflight INTO TABLE rt_flights WHERE carrid = iv_carrid AND connid = iv_connid.
  ENDMETHOD.

ENDCLASS.

PARAMETERS: pa_car TYPE sflight-carrid DEFAULT 'LH',
            pa_con TYPE sflight-connid DEFAULT '0400'.

START-OF-SELECTION.
  DATA(gt_flight_list) = lcl_flights=>get_flights(
                       iv_carrid =  pa_car
                       iv_connid = pa_con ).
  TRY.
      cl_salv_table=>factory(
        IMPORTING
          r_salv_table   =  DATA(go_alv)   " Basis Class Simple ALV Tables
        CHANGING
          t_table        = gt_flight_list

          ).
      DATA: lv_string TYPE string.
    CATCH cx_salv_msg INTO DATA(lc_msg).
      lv_string = lc_msg->get_text( ).   " <
      MESSAGE lv_string TYPE 'I'.
  ENDTRY.
  go_alv->display( ).
