*&---------------------------------------------------------------------*
*& Report YPROGB30_MAKEDATA4
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT YPROGB30_MAKEDATA4.

DATA: lt_grade TYPE TABLE OF ztgrade_cl2t4,
      ls_grade TYPE ztgrade_cl2t4,
      lt_user  TYPE TABLE OF ztuser_cl2t4,
      lt_test  TYPE TABLE OF zttest_cl2t4.

* 1. 기준 데이터(유저, 시험) 가져오기
SELECT * FROM ztuser_cl2t4 INTO TABLE lt_user.
SELECT * FROM zttest_cl2t4 INTO TABLE lt_test.

IF lt_user IS INITIAL OR lt_test IS INITIAL.
  WRITE: '유저 또는 시험 마스터 데이터가 부족합니다.'.
  RETURN.
ENDIF.

* 2. 기존 성적 데이터 삭제 (초기화)
DELETE FROM ztgrade_cl2t4.

* 랜덤 객체 생성
DATA(lo_rand) = cl_abap_random_int=>create(
    seed = CONV i( sy-uzeit )
    min  = 0
    max  = 1000 ). " 기본 범위, 루프 내에서 재설정 가능

* 3. 이중 루프: 모든 유저가 모든 시험에 참여
LOOP AT lt_user INTO DATA(ls_user).
  LOOP AT lt_test INTO DATA(ls_test).
    CLEAR ls_grade.

    ls_grade-user_id = ls_user-user_id.
    ls_grade-test_id = ls_test-test_id.

    " 시험 마스터의 만점(예: ls_test-max_point) 범위 내에서 랜덤 점수 생성
    " 필드명이 다르다면 ls_test-뒤의 필드명을 실제 만점 필드명으로 수정하세요.
    DATA(lv_max) = ls_test-end_point.

    IF lv_max > 0.
      " 만점 범위에 맞춰 랜덤값 추출 (0 ~ 만점)
      ls_grade-point = lo_rand->get_next( ) MOD ( lv_max + 1 ).
    ELSE.
      ls_grade-point = 0.
    ENDIF.

    APPEND ls_grade TO lt_grade.
  ENDLOOP.
ENDLOOP.

* 4. 데이터 삽입
INSERT ztgrade_cl2t4 FROM TABLE lt_grade.

IF sy-subrc = 0.
  DESCRIBE TABLE lt_grade LINES DATA(lv_lines).
  WRITE: / |총 { lv_lines }건의 성적 데이터가 생성되었습니다.|.
ELSE.
  WRITE: / '데이터 생성 중 오류가 발생했습니다.'.
ENDIF.
