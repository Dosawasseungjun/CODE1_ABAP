*&---------------------------------------------------------------------*
*& Report ZPROGB30_0004
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZPROGB30_0004.

*PARAMETERS pa_age TYPE I.

*IF pa_age IS NOT INITIAL AND pa_age >= 8.
*  MESSAGE '8세 이상입니다.' TYPE 'I'.
*ELSE.
*  "ELSE문의 로직 실행
*  MESSAGE '8세 이상만 입력해주세요' TYPE 'E'.
*ENDIF.

*IF pa_age IS INITIAL.
*  MESSAGE '나이를 입력해주세요' TYPE 'E'.
*"EQ LE GE LT GT NE 등도 사용할 수 있다
*ELSEIF pa_age <= 13 AND pa_age >= 8.
*  WRITE '초등학생 입니다'.
*ELSEIF pa_age GT 13 AND pa_age LE 16.
*  WRITE '중학생 입니다'.
*ELSEIF pa_age GT 16 AND pa_age LE 19.
* WRITE ' 고등학생 입니다'.
*ELSE.
*  WRITE '성인입니다.'.
*ENDIF.

**********************************************************************

*PARAMETERS pa_curr TYPE C LENGTH 3.
*
*CASE pa_curr.
*  WHEN 'USD'.
*    WRITE: '달러를 선택하였습니다.'.
*  WHEN 'EUR'.
*    WRITE: '유로를 선택하였습니다.'.
*  WHEN 'KRW'.
*    WRITE '한화를 선택하였습니다.'.
*  WHEN OTHERS.
*    MESSAGE 'USD, EUR, KRW 중 하나를 입력하세요' TYPE 'E'.
*ENDCASE.

**********************************************************************

*PARAMETERS: pa_check AS CHECKBOX.
*WRITE: pa_check. "체크 될 시 'X'가 들어옴 ㅋㅋ
*
*CASE 'X'.
*  WHEN pa_check.
*    WRITE '체크되었습니다'.
*  WHEN OTHERS.
*    WRITE '체크되지 않았습니다람쥐돌이'.
*ENDCASE.

**********************************************************************

DATA: gv_num TYPE I,
      gv_len TYPE string,
      gv_sqrt TYPE I,
      gv_ipow TYPE I.

gv_num = abs( -20 ).
gv_len = strlen( 'Hello World' ).
gv_sqrt = sqrt( abs( 9 ) ).
gv_ipow = ipow( base = 5 exp = 3 ).

WRITE: / '절대값 abs : ' , gv_num,
       / '문자열길이 len : ' , gv_len,
       / '제곱근 sqrt : ', gv_sqrt,
       / '지수 ipow : ', gv_ipow.
