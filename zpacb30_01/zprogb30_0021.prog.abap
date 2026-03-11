*&---------------------------------------------------------------------*
*& Report ZPROGB30_0021
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZPROGB30_0021.

*DATA: BEGIN OF ls_flight,
*      CARRID TYPE S_CARR_ID, "SCARR
*      CONNID TYPE S_CONN_ID, "SPFLI
*      CARRNAME TYPE S_CARRNAME, "SCARR
*      CITYFROM TYPE S_FROM_CIT, "SPFLI
*    END OF ls_flight.
*DATA: lt_flight LIKE TABLE OF ls_flight.
*
*SELECT A~CARRID
*       B~CONNID
*       A~CARRNAME
*       B~CITYFROM
*  INTO TABLE lt_flight
*  FROM SCARR as A INNER JOIN SPFLI as B
*    ON A~CARRID = B~CARRID
*  WHERE A~CARRID = 'AA'.
*
*IF SY-SUBRC = 0.
*  cl_demo_output=>display( lt_flight ).
*ENDIF.

**********************************************************************
*TYPES: BEGIN OF ts_data,
*        CARRID TYPE SCARR-CARRID, "scarr
*        CONNID TYPE SFLIGHT-CONNID, "sflight
*        FLDATE TYPE SFLIGHT-FLDATE, "sflight
*      END OF ts_data.
*
*DATA: gs_data TYPE ts_data,
*      gt_data TYPE TABLE OF ts_data.
*
*SELECT c~CARRID f~CONNID f~FLDATE
*  INTO TABLE gt_data
*  FROM SCARR as c INNER JOIN SFLIGHT as f
*    ON c~carrid = f~carrid
*  WHERE c~carrid = 'AA'.
*
*IF sy-subrc = 0.
*  cl_demo_output=>display( gt_data ).
*ENDIF.

**********************************************************************
DATA: BEGIN OF ls_flight,
      CARRID TYPE S_carr_ID, "sflight
      CONNID TYPE S_CONN_ID, "SPFLI
      CITYFROM TYPE S_FROM_CIT, "SPFLI
      PLANETYPE TYPE sflight-planetype, "sflight
    END OF ls_flight.
DATA: lt_flight LIKE TABLE OF ls_flight.

 AUTHORITY-CHECK OBJECT 'S_CARRID'
  ID 'CARRID' FIELD 'AA'
  ID 'ACTVT' FIELD '03'.
IF sy-subrc <> 0. "권한X
  MESSAGE '권한 없음' TYPE 'E'.
  ELSE. "권한O
    SELECT a~carrid b~connid b~cityfrom a~PLANETYPE
      INTO TABLE lt_flight
      FROM sflight as a inner join spfli as b
        ON a~carrid = b~carrid
        AND a~connid = b~connid
      WHERE a~carrid BETWEEN 'AA' AND 'AZ'.

    IF SY-SUBRC = 0.
      cl_demo_output=>display( lt_flight ).
    ENDIF.
ENDIF.
