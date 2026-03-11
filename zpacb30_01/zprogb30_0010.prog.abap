*&---------------------------------------------------------------------*
*& Report ZPROGB30_0010
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZPROGB30_0010.

*TYPES tv_result TYPE P LENGTH 16 DECIMALS 2.
*
*PARAMETERS: pa_int1 TYPE I,
*            pa_int2 TYPE I.
*
*DATA: gv_result TYPE tv_result.
*
*CALL FUNCTION 'BC400_MOS_POWER'
*  EXPORTING
*   iv_base = pa_int1
*   IV_POWER                    = pa_int2
*  IMPORTING
*   EV_RESULT                   = gv_result
*  EXCEPTIONS
*   POWER_VALUE_TOO_HIGH        = 1
*   RESULT_VALUE_TOO_HIGH       = 2
*   OTHERS  = 3
*  .
*
*WRITE gv_result.
*
*IF sy-subrc <> 0.
** Implement suitable error handling here
*ENDIF.

**********************************************************************

WRITE: / sy-datum+0(4), "YYYY-MM-DD
       / sy-datum+4(2),
       / sy-datum+6(2).

* STRING 타입을 가진 gv_result라는 변수 선언
* 서브루틴 getToday 선언. 이 때  Call by value & result 파라미터로 gv_result를 받는다.
* 서브루틴 안에다가, 로직을 구성한다. 해당 서브루틴은 받아온 변수에 '오늘은 2025년 11월 20일 입니다' 라는 값을 넣어서 돌려준다.
* 메인 프로그램에서, 완성된 문자열(오늘 날짜 정보 )을 출력하도록한다.

* 문자열 합치기
* CONCATENATE 문자1 문자2 문자3 INTO 담을 변수

DATA: gv_result TYPE string.

PERFORM getToday
  CHANGING gv_result.

WRITE gv_result.
*&---------------------------------------------------------------------*
*& Form getToday
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      <-- GV_RESULT
*&---------------------------------------------------------------------*
FORM getToday  CHANGING VALUE(p_gv_result).
  CONCATENATE '오늘은' space sy-datum+0(4) '년' space sy-datum+4(2) '월' space sy-datum+6(2) '일' space '입니다!    !'
      INTO p_gv_result RESPECTING BLANKS.
ENDFORM.
