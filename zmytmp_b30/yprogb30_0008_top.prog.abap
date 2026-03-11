*&---------------------------------------------------------------------*
*& Include          YPROGB30_0008_TOP
*&---------------------------------------------------------------------*

DATA: BEGIN OF gs_data,
        carrid    TYPE s_carr_id,     "DV_FLIGHTS
        carrname  TYPE s_carrname,    "SCARR
        connid    TYPE s_conn_id,     "DV_FLIGHTS
        fldate    TYPE s_date,        "DV_FLIGHTS
        cityfrom  TYPE s_from_cit,    "DV_FLIGHTS
        cityto    TYPE s_to_city,     "DV_FLIGHTS
        countryfr TYPE land1,         "DV_FLIGHTS
        countryto TYPE land1,         "DV_FLIGHTS
      END OF gs_data.

DATA: BEGIN OF gs_name,
        carrid    TYPE s_carr_id,     "DV_FLIGHTS
        carrname  TYPE s_carrname,    "SCARR
      END OF gs_name.

DATA: gs_flight TYPE dv_flights,
      gt_flight TYPE TABLE OF dv_flights,
      gt_itab LIKE TABLE OF gs_data,
      gt_name LIKE TABLE OF gs_name.

" 2025-12-24 : salv 관련 변수 선언
DATA: go_salv TYPE REF TO cl_salv_table.

SELECT-OPTIONS: so_car FOR gs_flight-carrid NO-EXTENSION,
                so_con FOR gs_flight-connid NO-EXTENSION,
                so_fdt FOR gs_flight-fldate NO-EXTENSION NO INTERVALS.
