*&---------------------------------------------------------------------*
*& Include          MZMDPB30_005_I01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0100 INPUT.
CASE ok_code.
  WHEN 'BACK'.
    CALL FUNCTION 'POPUP_TO_CONFIRM'
      EXPORTING
        titlebar = 'information'
        text_question               = '정말로 뒤로 가시겠습니까?'
     IMPORTING
       ANSWER                      = gv_answer
     EXCEPTIONS
       TEXT_NOT_FOUND              = 1
       OTHERS                      = 2
              .
    IF sy-subrc <> 0.
      MESSAGE '오류 발생이욤ㅋㅋ' TYPE 'E'.
    ELSE.
      IF gv_answer = '1'.
        LEAVE TO SCREEN 0.
      ENDIF.
    ENDIF.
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
    LEAVE TO SCREEN 0.
  WHEN 'CANCEL'.
    LEAVE PROGRAM.
  WHEN OTHERS.
ENDCASE.
ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  CHECK_INPUTS  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE check_inputs INPUT.
  SELECT SINGLE *
      FROM sbook
      INTO CORRESPONDING FIELDS OF sdyn_book
      WHERE carrid = sdyn_book-carrid AND connid = sdyn_book-connid AND fldate = sdyn_book-fldate AND bookid = sdyn_book-bookid.

    IF sy-subrc <> 0 OR sdyn_book-cancelled = 'X'.
      flag = 0.
      IF sdyn_book-carrid IS INITIAL.
        SET CURSOR FIELD 'SDYN_BOOK-CARRID'.
      ELSEIF sdyn_book-connid IS INITIAL.
        SET CURSOR FIELD 'SDYN_BOOK-CONNID'.
      ELSEIF sdyn_book-fldate IS INITIAL.
        SET CURSOR FIELD 'SDYN_BOOK-FLDATE'.
      ELSE.
        SET CURSOR FIELD 'SDYN_BOOK-BOOKID'.
      ENDIF.
      MESSAGE '취소된 항공편이거나 없는 항공편 입니다.' TYPE 'E'.
    ELSE.
      flag = 1.
    ENDIF.
ENDMODULE.
