*&---------------------------------------------------------------------*
*& Include          MZEXB30001_I01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  MY_BUTTON  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE my_button INPUT.
  CASE ok_code.
    WHEN 'CHBTN1'. "scarr button
      gv_mod = 0.
    WHEN 'CHBTN2'. "sflight button
      gv_mod = 1.
    WHEN 'CHBTN3'. "search button
      IF gv_mod = 0.
        SELECT SINGLE *
          FROM scarr
          INTO CORRESPONDING FIELDS OF zscarrflight_b30
          WHERE carrid = sflight-carrid.
      ELSEIF gv_mod = 1.
        SELECT SINGLE *
          FROM sflight
          INTO CORRESPONDING FIELDS OF zscarrflight_b30
          WHERE carrid = sflight-carrid
          AND connid = sflight-connid
          AND fldate = sflight-fldate.
      ELSE.
        MESSAGE 'scarr 혹은 sflight 버튼을 먼저 눌러주세요' TYPE 'I'.
      ENDIF.
    WHEN 'BACK' OR 'EXIT' OR 'CANCEL'.
      LEAVE TO SCREEN 0.
    WHEN OTHERS.
  ENDCASE.
ENDMODULE.
