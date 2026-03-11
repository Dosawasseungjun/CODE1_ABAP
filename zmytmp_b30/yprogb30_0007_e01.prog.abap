*&---------------------------------------------------------------------*
*& Include          YPROGB30_0005_E01
*&---------------------------------------------------------------------*

*&---------------------------------------------------------------------*
*& Include          YPROGB30_0004_E01
*&---------------------------------------------------------------------*

INITIALIZATION.
  so_car-sign = 'I'.
  so_car-option = 'BT'.
  so_car-low = 'AA'.
  so_car-high = 'QF'.
  APPEND so_car.
  CLEAR so_car.

  so_car-sign = 'E'.
  so_car-option = 'EQ'.
  so_car-low = 'AZ'.
  APPEND so_car.
  CLEAR so_car.

  tab_strip-activetab = 'COMM3'.
  tab_strip-dynnr = '1300'.

  gv_text = 'Hide Detail'.

AT SELECTION-SCREEN OUTPUT. "PBO
  CASE sy-dynnr.
    WHEN '1100'.
      LOOP AT SCREEN.
        IF screen-group1 = 'DET'.
          screen-active = gv_mode.
        ENDIF.
        MODIFY SCREEN.
    ENDLOOP.
  ENDCASE.

AT SELECTION-SCREEN. "PAI
  CASE sscrfields-ucomm.
    WHEN 'DETAILS'.
      CHECK sy-dynnr = '1100'.
        IF gv_mode = '1'.
          gv_mode = '0'.
          gv_text = 'Show Detail'.
        ELSE.
          gv_mode = '1'.
          gv_text = 'Hide Detail'.
        ENDIF.
    WHEN OTHERS.
  ENDCASE.
*  CLEAR sscrfields-ucomm.


START-OF-SELECTION.
  CASE 'X'.
    WHEN pa_rad1.
      SELECT *
        FROM dv_flights
        INTO gs_flight
        WHERE carrid IN so_car
          AND connid IN so_con
          AND fldate IN so_date.

        WRITE: / gs_flight-carrid,
                 gs_flight-connid,
                 gs_flight-fldate,
                 gs_flight-countryfr,
                 gs_flight-countryto,
                 gs_flight-airpfrom,
                 gs_flight-airpto,
                 gs_flight-cityfrom,
                 gs_flight-cityto.
        ENDSELECT.
    WHEN pa_rad2.
      SELECT *
        FROM dv_flights
        INTO gs_flight
        WHERE carrid IN so_car
          AND connid IN so_con
          AND fldate IN so_date
          AND countryfr = dv_flights~countryto.

        WRITE: / gs_flight-carrid,
                 gs_flight-connid,
                 gs_flight-fldate,
                 gs_flight-countryfr,
                 gs_flight-countryto,
                 gs_flight-airpfrom,
                 gs_flight-airpto,
                 gs_flight-cityfrom,
                 gs_flight-cityto.
        ENDSELECT.
    WHEN pa_rad3.
      SELECT *
        FROM dv_flights
        INTO gs_flight
        WHERE carrid IN so_car
          AND connid IN so_con
          AND fldate IN so_date
          AND countryfr <> dv_flights~countryto.

        WRITE: / gs_flight-carrid,
                 gs_flight-connid,
                 gs_flight-fldate,
                 gs_flight-countryfr,
                 gs_flight-countryto,
                 gs_flight-airpfrom,
                 gs_flight-airpto,
                 gs_flight-cityfrom,
                 gs_flight-cityto.
        ENDSELECT.
    WHEN OTHERS.
      CLEAR gs_flight.
  ENDCASE.
