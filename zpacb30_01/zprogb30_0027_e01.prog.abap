*&---------------------------------------------------------------------*
*& Include          ZPROGB30_0027_E01
*&---------------------------------------------------------------------*
INITIALIZATION.
  so_car-sign = 'I'.
  so_car-option = 'BT'.
  so_car-low = 'AA'.
  so_car-high = 'AZ'.
  APPEND so_car.
  CLEAR so_car.

  so_car-sign = 'E'.
  so_car-option = 'EQ'.
  so_car-low = 'LH'.
  APPEND so_car.
  CLEAR so_car.

  tab_strip-activetab = 'COMM3'.
  tab_strip-dynnr = '0103'.

  gv_text = '잠금 적용'.

*AT SELECTION-SCREEN ON pa_carr.
*  IF pa_carr IS INITIAL.
*    MESSAGE e003(ZMCB30).
*  ENDIF.

*AT SELECTION-SCREEN ON so_car.
*  IF so_car IS INITIAL.
*    MESSAGE e003(ZMCB30).
*  ENDIF.

*AT SELECTION-SCREEN ON RADIOBUTTON GROUP RAD.
*  IF pa_rad1 = 'X'.
*    MESSAGE e003(ZMCB30).
*  ENDIF.

*AT SELECTION-SCREEN ON BLOCK blk1. "에러나면 이 블럭만 활성화되어있고 나머지는 비활성화 (input check)
*  IF pa_rad3 = 'X' AND so_con IS NOT INITIAL.
*    MESSAGE e003(ZMCB30).
*  ENDIF.
*

AT SELECTION-SCREEN OUTPUT. "PBO
  LOOP AT SCREEN.
    IF screen-name CS 'RAD3'.
      screen-input = gv_mode.
    ENDIF.
    MODIFY SCREEN.
  ENDLOOP.

AT SELECTION-SCREEN. "PAI
  CASE sscrfields-ucomm.
    WHEN 'ON'.
      IF gv_mode = '1'.
        gv_mode = '0'.
        gv_text = '잠금 해제'.
      ELSE.
        gv_mode = '1'.
        gv_text = '잠금 적용'.
      ENDIF.
    WHEN OTHERS.
  ENDCASE.
*  CLEAR sscrfields-ucomm.

*AT SELECTION-SCREEN ON HELP-REQUEST FOR pa_carr.
*  CALL SCREEN 100 STARTING AT 5 5.

START-OF-SELECTION.
  SELECT *
    FROM dv_flights
    INTO TABLE gt_flight
    WHERE carrid = 'AA'
      AND connid = '0017'.

  IF sy-subrc = 0.
*    LOOP AT gt_flight INTO gs_flight.
*      WRITE: / gs_flight-carrid,
*               gs_flight-connid,
*               gs_flight-fldate,
*               gs_flight-cityfrom,
*               gs_flight-cityto.
*    ENDLOOP.
    TRY.
        CALL METHOD cl_salv_table=>factory
          IMPORTING
            r_salv_table = go_salv "instance 받아오기
          CHANGING
            t_table      = gt_flight. "화면 출력할 itab
      CATCH cx_salv_msg.
        MESSAGE 'Error 발생' TYPE 'E'.
    ENDTRY.
    " ALV 기본으로 제공되는 기능들 세팅하기
    go_salv->get_functions( )->set_all( abap_true ).
    go_salv->display( ).

  ENDIF.
