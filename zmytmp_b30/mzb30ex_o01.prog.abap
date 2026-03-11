*&---------------------------------------------------------------------*
*& Include          MZB30EX_O01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Module STATUS_0100 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE status_0100 OUTPUT.
 SET PF-STATUS 'S100'.
 SET TITLEBAR 'T100'.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module CLEAR_OK_CODE OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE clear_ok_code OUTPUT.
CLEAR ok_code.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module SET_TABSTRIP OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE set_tabstrip OUTPUT.
CASE my_tabstrip-activetab.
  WHEN 'TAB01'.
    gv_dynnr = '0110'.
  WHEN 'TAB02'.
    gv_dynnr = '0120'.
  WHEN 'TAB03'.
    gv_dynnr = '0130'.
  WHEN OTHERS.
    gv_dynnr = '0110'.
    my_tabstrip-activetab = 'TAB01'.

ENDCASE.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module SET_FIRST_SCREEN OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE set_first_screen OUTPUT.
  SELECT SINGLE *
    INTO CORRESPONDING FIELDS OF zstrsflightb04
    FROM sflight
    WHERE carrid = zallflightb30-carrid
      AND connid = zallflightb30-connid
      AND fldate = zallflightb30-fldate.

    IF sy-subrc <> 0.
      CLEAR zstrsflightb04.
      MESSAGE 'carrid, connid, fldate를 입력해주세용~' TYPE 'I'.
    ELSE.
      gv_rem = zstrsflightb04-seatsmax - zstrsflightb04-seatsocc.
     gv_rem_b = zstrsflightb04-seatsmax_b - zstrsflightb04-seatsocc_b.
     gv_rem_f = zstrsflightb04-seatsmax_f - zstrsflightb04-seatsocc_f.
     CALL FUNCTION 'Z_BC400_B30_COMP_PERCENTAGE'
       EXPORTING
         iv_act                 = zstrsflightb04-seatsocc + zstrsflightb04-seatsocc_b + zstrsflightb04-seatsocc_f
         iv_max                 = zstrsflightb04-seatsmax + zstrsflightb04-seatsmax_b + zstrsflightb04-seatsmax_f
      IMPORTING
        EV_PERCENTAGE          = gv_perc
      EXCEPTIONS
        DIVISION_BY_ZERO       = 1
        OTHERS                 = 2.

      IF gv_perc < 90 .
        icon_name = 'ICON_LED_GREEN'.
      ELSE.
        icon_name = 'ICON_LED_RED'.
      ENDIF.

      IF sy-subrc <> 0.
        MESSAGE '나누는 중에 오류가 발생했습니다.' TYPE 'E'.
      ENDIF.
    ENDIF.
              .

ENDMODULE.
*&---------------------------------------------------------------------*
*& Module SET_BOOK_SCREEN OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE set_book_screen OUTPUT.
  SELECT SINGLE *
    INTO CORRESPONDING FIELDS OF ZSTRSBOOKB04
    FROM SBOOK
    WHERE carrid = zallflightb30-carrid
      AND connid = zallflightb30-connid
      AND fldate = zallflightb30-fldate
      AND bookid = zallflightb30-bookid.

   IF sy-subrc <> 0.
     CLEAR ZSTRSBOOKB04.
     MESSAGE 'carrid, connid, fldate, bookid를 입력해주세용~' TYPE 'I'.
    ENDIF.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module SET_CUS_SCREEN OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE set_cus_screen OUTPUT.
  SELECT SINGLE *
      INTO CORRESPONDING FIELDS OF ZSTRSCUSTOMB04
      FROM SCUSTOM
      WHERE id = zallflightb30-customid.

  IF sy-subrc <> 0.
    CLEAR ZSTRSCUSTOMB04.
    MESSAGE '제대로된 고객 id를 입력해주세용~' TYPE 'I'.
   ENDIF.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module STATUS_0200 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE status_0200 OUTPUT.
 SET PF-STATUS 'S200'.
 SET TITLEBAR 'T200'.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module SET_CUST_INFO OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE set_cust_info OUTPUT.
  IF zallflightb30-customid IS NOT INITIAL
      AND SCUSTOM IS INITIAL.
      SELECT SINGLE *
        FROM SCUSTOM
        INTO CORRESPONDING FIELDS OF SCUSTOM
       WHERE ID = zallflightb30-CUSTOMID.
    ENDIF.

    IF SY-SUBRC <> 0.
      MESSAGE '존재하지 않는 고객 정보입니다.' TYPE 'E'.
    ENDIF.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module SEARCH_INFO OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE search_info OUTPUT.
  IF SCUSTOM IS NOT INITIAL.
    MOVE-CORRESPONDING SCUSTOM TO gs_scustom.
  ENDIF.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module SET_USER_NAME OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE set_user_name OUTPUT.
  IF scustom-name IS NOT INITIAL.
    btn_pretext = scustom-name.
  ELSE.
    btn_pretext = ''.
  ENDIF.

ENDMODULE.
*&---------------------------------------------------------------------*
*& Module SET_VISIT_TEXT OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE set_visit_text OUTPUT.
  DATA: gi_diff TYPE I,
        gs_str TYPE string.
  IF gv_odate IS INITIAL.
    visit_text = ''.
  ELSE.
    gi_diff = sy-datum - gv_odate.
    gs_str = gi_diff.
    IF gi_diff < 70.
      CONCATENATE '이 고객은 휴면 고객이 아닙니다. 지난 예약 : ' gs_str ' 일 전' INTO visit_text RESPECTING BLANKS.
    ELSE.
      CONCATENATE '이 고객은 휴면 고객입니다. 지난 예약 : ' gs_str ' 일 전' INTO visit_text RESPECTING BLANKS.
    ENDIF.
  ENDIF.

ENDMODULE.
*&---------------------------------------------------------------------*
*& Module SET_ICON OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE set_icon OUTPUT.
  CALL FUNCTION 'ICON_CREATE'
    EXPORTING
      name                        = icon_name
   IMPORTING
     RESULT                      = iconfield1
   EXCEPTIONS
     ICON_NOT_FOUND              = 1
     OUTPUTFIELD_TOO_SHORT       = 2
     OTHERS                      = 3
            .
  IF sy-subrc <> 0.
    MESSAGE 'ICON 제작 중 뭔가 문제가 있네용..' TYPE 'E'.
  ENDIF.

ENDMODULE.
