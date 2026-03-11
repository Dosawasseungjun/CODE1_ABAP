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

AT SELECTION-SCREEN ON BLOCK inp_chk.
  CHECK pa_rad2 = 'X' AND pa_ctry = space.
    MESSAGE e003(bc405).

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
          AND countryfr = dv_flights~countryto
          AND countryfr = pa_ctry.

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
