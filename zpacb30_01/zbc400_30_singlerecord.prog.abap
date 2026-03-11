*&---------------------------------------------------------------------*
*& Report ZBC400_30_SINGLERECORD
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZBC400_30_SINGLERECORD.

*DATA: gs_data TYPE bc400_s_connection.
*
*PARAMETERS: pv_id1 TYPE s_carr_id,
*            pv_id2 TYPE s_conn_id.
*
*CALL FUNCTION 'Z_BC400_B30_CONNECTION_GET'
*  EXPORTING
*    iv_carrid = pv_id1
*    iv_connid = pv_id2
* IMPORTING
*   ES_CONNECTION       = gs_data
* EXCEPTIONS
*   NO_DATA   = 1
*   OTHERS    = 2
*  .
*
*IF sy-subrc <> 0.
*  MESSAGE '예기치 못한 오류가 발생했어요 ㅠㅠ' TYPE 'E'.
*ENDIF.
*
*WRITE:/ gs_data-carrid, gs_data-connid, gs_data-fltime, gs_data-airpfrom, gs_data-airpto, gs_data-arrtime, gs_data-cityfrom, gs_data-cityto.

**********************************************************************

DATA: gt_tb1 TYPE bc400_t_flights,
      gt_tb2 LIKE gt_tb1.

PARAMETERS: pa_car TYPE s_carr_id,
            pa_con TYPE s_conn_id.

CALL FUNCTION 'Z_BC400_B30_FLIGHTLIST_GET'
  EXPORTING
    iv_carrid = pa_car
    iv_connid = pa_con
 IMPORTING
   ET_FLIGHTS       = gt_tb1
 EXCEPTIONS
   NO_DATA   = 1
   OTHERS    = 2
  .
IF sy-subrc <> 0.
* Implement suitable error handling here
  MESSAGE '데이터가 없나봐용 ㅠㅠ' TYPE 'E'.
ELSE.
  cl_demo_output=>display( gt_tb1 ).
ENDIF.

CALL FUNCTION 'Z_BC400_B30_FLIGHTLIST_GET_OPT'
  EXPORTING
    iv_carrid = pa_car
    iv_connid = pa_con
 IMPORTING
   ET_FLIGHTS       = gt_tb2
 EXCEPTIONS
   NO_DATA   = 1
   OTHERS    = 2
  .
IF sy-subrc <> 0.
* Implement suitable error handling here
  MESSAGE '데이터가 없나봐용22222 ㅠㅠ' TYPE 'E'.
ELSE.
  cl_demo_output=>display( gt_tb2 ).
ENDIF.
