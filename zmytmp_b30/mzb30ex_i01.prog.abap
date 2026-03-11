*&---------------------------------------------------------------------*
*& Include          MZB30EX_I01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0100 INPUT.
CASE ok_code.
  WHEN 'BACK'.
    LEAVE TO SCREEN 0.
  WHEN 'TAB01' OR 'TAB02' OR 'TAB03'.
    my_tabstrip-activetab = ok_code.
  WHEN 'FLI_INFO'.
    CALL SCREEN 300.
  WHEN 'RES_INFO'.
    CALL SCREEN 200.
  WHEN 'CUS_INFO'.
    CALL SCREEN 400.
  WHEN OTHERS.
ENDCASE.
ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  EXIT  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exit INPUT.
CASE ok_code.
  WHEN 'EXIT' OR 'CANCEL'.
    LEAVE PROGRAM.
  WHEN OTHERS.
ENDCASE.
ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0200  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0200 INPUT.
CASE ok_code.
  WHEN 'CHBTNFLT'.
    SELECT *
      FROM ZTSBOOK_CL204
      WHERE ( @zallflightb30-carrid IS INITIAL OR carrid = @zallflightb30-carrid )
        AND ( @zallflightb30-connid IS INITIAL OR connid = @zallflightb30-connid )
        AND ( @ZSTEDDATEB30-st_date IS INITIAL OR order_date >= @ZSTEDDATEB30-st_date )
        AND ( @ZSTEDDATEB30-ed_date IS INITIAL OR order_date <= @ZSTEDDATEB30-ed_date )
        AND ( @zallflightb30-smoker <> 'X' OR  smoker = 'X')
        AND ( @zallflightb30-cancelled <> 'X' OR cancelled = 'X' )
      INTO CORRESPONDING FIELDS OF TABLE @lt_resv.

      cl_demo_output=>display( lt_resv ).
  WHEN 'BACK'.
    LEAVE TO SCREEN 0.
  WHEN OTHERS.
ENDCASE.
ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  SEARCH_INFO_300  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE search_info_300 INPUT.

  CASE ok_code.
    WHEN 'RSBTN'.

      SELECT f~carrid, f~connid, p~cityfrom, p~cityto, f~fldate, p~fltime, f~price, f~currency,
            f~seatsmax, f~seatsocc, f~seatsmax_b, f~seatsocc_b, f~seatsmax_f, f~seatsocc_f
        FROM ZTSFLIGHT_CL204 AS f INNER JOIN ZTSPFLI_CL204 AS p
          ON f~carrid = p~carrid AND F~CONNID = P~CONNID
       WHERE ( @sflight-carrid IS INITIAL OR f~carrid = @sflight-carrid )
        AND ( @sflight-connid IS INITIAL OR f~connid = @sflight-connid )
        AND ( @sflight-fldate IS INITIAL OR f~fldate = @sflight-fldate )
        AND ( @spfli-cityfrom IS INITIAL OR p~cityfrom = @spfli-cityfrom )
        AND ( @spfli-cityto IS INITIAL OR p~cityto = @spfli-cityto )
        INTO CORRESPONDING FIELDS OF TABLE @gt_flight.

      IF sy-subrc = 0.
        LOOP AT gt_flight into gs_flight.
          gs_flight-seatsremain = gs_flight-seatsmax - gs_flight-seatsocc.
          gs_flight-seatsremain_b = gs_flight-seatsmax_b - gs_flight-seatsocc_b.
          gs_flight-seatsremain_f = gs_flight-seatsmax_f - gs_flight-seatsocc_f.

          CALL FUNCTION 'Z_BC400_B30_COMP_PERCENTAGE'
            EXPORTING
              iv_act                 = gs_flight-seatsocc + gs_flight-seatsocc_b + gs_flight-seatsocc_f
              iv_max                 = gs_flight-seatsmax + gs_flight-seatsmax_b + gs_flight-seatsmax_f
           IMPORTING
             EV_PERCENTAGE          = gs_flight-rate
           EXCEPTIONS
             DIVISION_BY_ZERO       = 1
             OTHERS                 = 2
                    .
          IF sy-subrc <> 0.
            MESSAGE '0으로 나눌 수 없습니다.' TYPE 'E'.
          ENDIF.

          modify gt_flight from gs_flight.
        ENDLOOP.
        cl_demo_output=>display( gt_flight ).
      ENDIF.

  ENDCASE.

ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  SET_CUST_HIST  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE set_cust_hist INPUT.
  CASE ok_code.
    WHEN 'HSBTN'.
      SELECT *
        FROM  ZTSBOOK_CL204
        INTO CORRESPONDING FIELDS OF TABLE gt_sbook
       WHERE customid = scustom-id
        ORDER BY fldate DESCENDING.

      IF sy-subrc = 0.
        cl_demo_output=>display( gt_sbook ).
      ELSE.
        MESSAGE '예약 이력이 없습니다.' TYPE 'I'.
      ENDIF.
    WHEN OTHERS.
  ENDCASE.
ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  SEARCH_INFO  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE search_info INPUT.
CASE ok_code.
    WHEN 'SEBTN'.
      SELECT SINGLE *
        FROM ZTSCUSTOM_CL204
        INTO CORRESPONDING FIELDS OF scustom
       WHERE id = scustom-id.

       DATA: lv_tmp TYPE sy-subrc.
        lv_tmp = sy-subrc.

      SELECT SINGLE MAX( order_date )
        FROM ZTSBOOK_CL204
        INTO gv_odate
        WHERE customid = scustom-id.

      IF lv_tmp <> 0 OR sy-subrc <> 0.
        CLEAR scustom.
        CLEAR gv_odate.
        MESSAGE '존재하지 않는 고객 정보입니다.' TYPE 'I'.
      ENDIF.
  ENDCASE.
ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0110  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0110 INPUT.
IF gv_perc < 90 .
  icon_name = 'ICON_LED_GREEN'.
ELSE.
  icon_name = 'ICON_LED_RED'.
ENDIF.
ENDMODULE.
