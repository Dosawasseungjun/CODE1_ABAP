*&---------------------------------------------------------------------*
*& Include          MZB30005_I01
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
  WHEN 'EXIT' OR 'CANCEL'.
    LEAVE PROGRAM.
  WHEN OTHERS.
ENDCASE.
ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  CHECK_INPUT  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE check_input INPUT.
*  IF scarr-carrid IS NOT INITIAL . ON INPUT 처리해서 없어도 ㄱㅊ
    SELECT SINGLE carrid
      FROM spfli
      INTO scarr-carrid
      WHERE carrid = scarr-carrid.
   IF sy-subrc <> 0.
     MESSAGE '해당 항공사 데이터는 존재하지 않습니다.' TYPE 'E'.
   ENDIF.
*  ENDIF.
ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  CHECK_INPUTS  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE check_inputs INPUT.
*IF sdyn_conn-carrid IS NOT INITIAL AND sdyn_conn-connid IS NOT INITIAL.
  SELECT SINGLE *
    FROM spfli
    INTO CORRESPONDING FIELDS OF sdyn_conn
    WHERE carrid = sdyn_conn-carrid AND connid = sdyn_conn-connid.

    IF sy-subrc <> 0.
      MESSAGE '해당항공사의 항공편이 존재하지 않습니다.' TYPE 'E'.
    ENDIF.
*ENDIF.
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
