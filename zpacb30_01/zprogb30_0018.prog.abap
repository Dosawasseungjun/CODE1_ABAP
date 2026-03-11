*&---------------------------------------------------------------------*
*& Report ZPROGB30_0018
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zprogb30_0018.

*DATA: gs_spfli TYPE spfli.
*
*SELECT SINGLE *
*  FROM spfli
*  INTO gs_spfli
*  WHERE carrid = 'AA' AND connid = '0017'.

*CLEAR gs_spfli.
*
*SELECT SINGLE CONNID CITYFROM CITYTO
*  FROM spfli
*  INTO CORRESPONDING FIELDS OF gs_spfli
*  WHERE carrid = 'AA' AND connid = '0017'.
*
*IF sy-subrc = 0 .
*  WRITE:/ gs_spfli-carrid, gs_spfli-connid, gs_spfli-cityfrom, gs_spfli-cityto.
*ENDIF.
*
*DATA: BEGIN OF gs_data,
*        carrid   TYPE s_carr_id,
*        carrname TYPE s_carrname,
*        cityfrom TYPE s_from_cit,
*        cityto   TYPE spfli-cityto,
*      END OF gs_data.
*
*SELECT SINGLE cityfrom cityto
*  FROM spfli
*  INTO gs_data
*  WHERE carrid = 'AA'.
*
*IF sy-subrc = 0.
*  WRITE:/ gs_data-carrid, gs_data-carrname,
*          gs_data-cityfrom, gs_data-cityto.
*ENDIF.


**********************************************************************

* select loop

*DATA: ls_connect TYPE bc400_s_connection,
*      lt_connects LIKE TABLE OF ls_connect.
*
*PARAMETERS: pa_car TYPE s_carr_id.
*
*SELECT *
*  FROM spfli
*  INTO CORRESPONDING FIELDS OF ls_connect
*  WHERE carrid = pa_car.
*  "여기선 sy-dbcnt로 index를 얻을 수 있음.
*    APPEND ls_connect TO lt_connects.
*
*ENDSELECT.
*
*IF sy-subrc <> 0.
*  MESSAGE 'Data is not exist' TYPE 'E'.
*ELSE.
*  cl_demo_output=>display( lt_connects ).
*ENDIF.

**********************************************************************
* ARray fetch

*DATA: gt_flight TYPE TABLE OF sflight,
*      gt_flight2 LIKE gt_flight.
*
*SELECT *
*  FROM sflight
*  INTO CORRESPONDING FIELDS OF TABLE gt_flight
*  WHERE carrid = 'AA'.
*
*IF sy-subrc = 0.
*  APPEND LINES OF gt_flight TO gt_flight2.
*
*  cl_demo_output=>display( gt_flight2 ).
*ENDIF.

**********************************************************************
*Select-options 살펴보기 - range 범위 값을 받고 싶을 때

DATA: gs_connect TYPE bc400_s_connection,
      gt_connect TYPE bc400_t_connections,
      gv_dt      TYPE s_date.

PARAMETERS: pa_car TYPE s_carr_id DEFAULT 'AA'.

SELECT-OPTIONS: so_con FOR gs_connect-connid DEFAULT '0017',
                so_fdt FOR gv_dt.
*SELECT-OPTIONS: so_con FOR s_conn_id. " 이런건 불가능 global datatype은 들어올 수 없음.

SELECT *
  INTO CORRESPONDING FIELDS OF TABLE gt_connect
  FROM spfli
  WHERE carrid = pa_car AND connid IN so_con AND fltime IN so_fdt.

LOOP AT gt_connect INTO gs_connect.
  WRITE:/ gs_connect-carrid, gs_connect-connid, gs_connect-fltime.
ENDLOOP.
