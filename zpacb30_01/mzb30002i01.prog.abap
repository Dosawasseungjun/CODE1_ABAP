*&---------------------------------------------------------------------*
*& Include          MZB30002I01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  CHECK_SFLIGHT  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE check_sflight INPUT.
 SELECT SINGLE carrid connid fldate price currency planetype seatsmax seatsocc paymentsum
   INTO CORRESPONDING FIELDS OF wa_flight
   FROM sflight
   WHERE carrid = sdyn_conn-carrid
   AND connid = sdyn_conn-connid
   AND fldate = sdyn_conn-fldate.

IF sy-subrc <> 0.
  CLEAR wa_flight.

  MESSAGE i007(bc410).
* Table entry for specified key does not exist
ENDIF.

ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0100 INPUT.
CASE ok_code.
  WHEN 'CHBTN1'.
    SELECT SINGLE carrid connid fldate price currency planetype seatsmax seatsocc paymentsum
    INTO CORRESPONDING FIELDS OF sdyn_conn
    FROM sflight
    WHERE carrid = sdyn_conn-carrid
    AND connid = sdyn_conn-connid
    AND fldate = sdyn_conn-fldate.
  WHEN 'CHBTN2' OR 'BACK' OR 'EXIT' OR 'CANCEL'.
    LEAVE TO SCREEN 0.
  WHEN 'CHBTN3'.
    gv_i = gv_i + 1.
    CLEAR counter01.
    counter01 = gv_i.
  WHEN OTHERS.
ENDCASE.
ENDMODULE.
