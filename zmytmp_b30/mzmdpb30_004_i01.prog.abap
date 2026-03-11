*&---------------------------------------------------------------------*
*& Include          MZMDPB30_004_I01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0100 INPUT.
CASE ok_code.
  WHEN 'BACK' OR 'EXIT' OR 'CANCEL'.
    LEAVE TO SCREEN 0.
  WHEN 'CHBTN01'.
    SELECT SINGLE *
      FROM sflight
      INTO CORRESPONDING FIELDS OF sdyn_conn
      WHERE carrid = sdyn_conn-carrid AND connid = sdyn_conn-connid AND
        fldate = ( SELECT MIN( fldate )
                    FROM sflight
                    WHERE carrid = sdyn_conn-carrid AND connid = sdyn_conn-connid
                    ).

    IF sy-subrc <> 0.
      MESSAGE '해당하는 데이터가 없습니다;;;'  TYPE 'E'.
    ELSE.
      DATA: lv_rem TYPE I.
      lv_rem = sdyn_conn-seatsmax - sdyn_conn-seatsocc.
      IF  lv_rem = 0.
        icon_name = 'ICON_LED_GREEN'.
      ELSEIF lv_rem < 10.
        icon_name = 'ICON_LED_YELLOW'.
      ELSE.
        icon_name = 'ICON_LED_RED'.
      ENDIF.


    ENDIF.
  WHEN OTHERS.
ENDCASE.
ENDMODULE.
