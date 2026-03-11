*&---------------------------------------------------------------------*
*& Include          YPROGB30_0008_E01
*&---------------------------------------------------------------------*

INITIALIZATION.
  so_car-sign = 'I'.
  so_car-option = 'BT'.
  so_car-low = 'AA'.
  so_car-high = 'QF'.
  APPEND so_car.
  CLEAR so_car.

START-OF-SELECTION.
  SELECT *
    FROM scarr
    INTO CORRESPONDING FIELDS OF TABLE gt_name
    WHERE carrid IN so_car.

   IF gt_name IS NOT INITIAL.
     SORT gt_name BY carrid.
     DELETE ADJACENT DUPLICATES FROM gt_name COMPARING carrid.
   ENDIF.

  SELECT *
    FROM dv_flights
    INTO CORRESPONDING FIELDS OF TABLE gt_itab
    FOR ALL ENTRIES IN gt_name
      WHERE carrid = gt_name-carrid
        AND connid IN so_con
        AND fldate IN so_fdt.

   LOOP AT gt_itab INTO gs_data.
     READ TABLE gt_name INTO gs_name WITH KEY carrid = gs_data-carrid.
     IF sy-subrc = 0.
       gs_data-carrname = gs_name-carrname.
     ELSE.
       CLEAR gs_data.
     ENDIF.
     MODIFY gt_itab FROM gs_data TRANSPORTING carrname.
   ENDLOOP.

   IF sy-subrc = 0.
     TRY.
     CALL METHOD cl_salv_table=>factory
       IMPORTING
         r_salv_table   = go_salv
       CHANGING
         t_table        = gt_itab
         .
       CATCH cx_salv_msg.
         MESSAGE 'Error 발생 입니다 ㅠㅠ' TYPE 'E'.
     ENDTRY.

     go_salv->get_functions( )->set_all( abap_true ).
     go_salv->display( ).

   ENDIF.
