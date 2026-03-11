*&---------------------------------------------------------------------*
*& Report YPROGB30_0003
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT YPROGB30_0003.

*PARAMETERS: pa_grade TYPE I,
*            pa_check AS CHECKBOX.
*
*WRITE '성적 : '.
*
*
*IF 80 LE pa_grade AND pa_grade LE 100.
*  WRITE: 'A'.
*ELSEIF pa_grade LT 80 AND pa_grade GE 60.
*  WRITE 'B'.
*ELSEIF pa_grade LT 60 AND pa_grade GE 40.
*  WRITE 'C'.
*ELSE.
*  WRITE 'F'.
*ENDIF.
*
*"괄호를 쓰고 싶으면  ( 내용 ) 처럼 괄호 안에 띄어쓰기가 필요하다.
*IF ( pa_grade GE 60 ) AND ( pa_grade LE 100 ) AND ( pa_check EQ 'X' ).
*  WRITE : (6)'우수상'.
*ENDIF.

**********************************************************************

PARAMETERS: pv_rad1 RADIOBUTTON GROUP RAD1 DEFAULT 'X',
            pv_rad2 RADIOBUTTON GROUP RAD1,
            pv_age TYPE I.

IF pv_age >= 20.
  WRITE '성인'.
ENDIF.

IF pv_rad1 EQ 'X'.
  WRITE '남성'.
ELSE.
  WRITE '여성'.
ENDIF.
