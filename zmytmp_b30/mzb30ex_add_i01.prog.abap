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
    WHEN 'EXIT'.
      LEAVE PROGRAM.
    WHEN 'CANCEL'.
      LEAVE TO SCREEN 0.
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
        FROM ztsbook_cl204
        WHERE ( @zallflightb30-carrid IS INITIAL OR carrid = @zallflightb30-carrid )
          AND ( @zallflightb30-connid IS INITIAL OR connid = @zallflightb30-connid )
          AND ( @zsteddateb30-st_date IS INITIAL OR order_date >= @zsteddateb30-st_date )
          AND ( @zsteddateb30-ed_date IS INITIAL OR order_date <= @zsteddateb30-ed_date )
          AND ( @zallflightb30-smoker <> 'X' OR  smoker = 'X')
          AND ( @zallflightb30-cancelled <> 'X' OR cancelled = 'X' )
        INTO CORRESPONDING FIELDS OF TABLE @gt_book_data.

      " cl_demo_output=>display( lt_resv ).
      CALL SCREEN 210.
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
      REFRESH gt_sflight_l.
      REFRESH gt_sflight_r.

      DATA: lt_spfli TYPE TABLE OF spfli,
            lv_carrid TYPE s_carr_id,
            lv_connid TYPE s_conn_id.
      lv_carrid = sflight-carrid.
      lv_connid = sflight-connid.
      CLEAR: gs_sflight_l, gt_sflight_l,
             gt_sflight_r.

      SELECT
      a~carrid,
      a~connid,
      a~fldate,
      a~price,
      a~currency,
      a~planetype,
      a~paymentsum,
      a~seatsmax,
      a~seatsocc,
      a~seatsmax_b,
      a~seatsocc_b,
      a~seatsmax_f,
      a~seatsocc_f,
      b~cityfrom,
      b~cityto
    FROM ztsflight_cl204 AS a
    INNER JOIN ztspfli_cl204 AS b
      ON b~carrid = a~carrid
     AND b~connid = a~connid
    WHERE ( @lv_carrid IS INITIAL OR a~carrid = @lv_carrid )
      AND ( @lv_connid IS INITIAL OR a~connid = @lv_connid )
    INTO CORRESPONDING FIELDS OF TABLE @gt_sflight_l.

      SORT gt_sflight_l BY carrid connid.
      DELETE ADJACENT DUPLICATES FROM gt_sflight_l
      COMPARING carrid connid.

      IF go_alv_flight_l IS NOT INITIAL AND go_alv_flight_R IS NOT INITIAL.
        CALL METHOD go_alv_flight_l->refresh_table_display
          EXCEPTIONS
            finished = 1
            OTHERS   = 2.

        CALL METHOD go_alv_flight_r->refresh_table_display
          EXCEPTIONS
            finished = 1
            OTHERS   = 2.

        IF sy-subrc <> 0.
          MESSAGE 'Refresh 작업 중 오류 발생' TYPE 'E'.
        ENDIF.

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
        FROM  ztsbook_cl204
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
    WHEN 'SELBTN'.
      CLEAR gt_filter_custom.
      IF ztscustom_cl204-id IS NOT INITIAL.
        CLEAR gs_filter_custom.
        gs_filter_custom-fieldname = 'ID'.
        gs_filter_custom-sign = 'I'.
        gs_filter_custom-option = 'EQ'.
        gs_filter_custom-low = ztscustom_cl204-id.
        APPEND gs_filter_custom TO gt_filter_custom.
      ENDIF.

      IF ztscustom_cl204-name IS NOT INITIAL.
        CLEAR gs_filter_custom.
        gs_filter_custom-fieldname = 'NAME'.
        gs_filter_custom-sign = 'I'.
        gs_filter_custom-option = 'CP'.
        gs_filter_custom-low = '*' && ztscustom_cl204-name && '*'.
        APPEND gs_filter_custom TO gt_filter_custom.
      ENDIF.

      CALL METHOD go_alv_custom->set_filter_criteria
        EXPORTING
          it_filter                 = gt_filter_custom
        EXCEPTIONS
          no_fieldcatalog_available = 1
          OTHERS                    = 2.

      IF sy-subrc <> 0.
        MESSAGE 'Filter 적용 중 에러 발생' TYPE 'E'.
      ENDIF.

      PERFORM refresh_alv USING go_alv_custom.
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
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0210  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0210 INPUT.
  CASE ok_code.
    WHEN 'BACK'.
      LEAVE TO SCREEN 0.
    WHEN OTHERS.
  ENDCASE.
ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0420  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0420 INPUT.
  CASE ok_code.
    WHEN 'SAVE'.
      PERFORM insert_data.
  ENDCASE.
ENDMODULE.
