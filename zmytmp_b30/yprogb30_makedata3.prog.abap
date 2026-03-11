*&---------------------------------------------------------------------*
*& Report YPROGB30_MAKEDATA3
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT YPROGB30_MAKEDATA3.

DATA: lt_log  TYPE TABLE OF ztclasslog_cl2t4,
      ls_log  TYPE ztclasslog_cl2t4,
      lt_user TYPE TABLE OF ztuser_cl2t4,
      ls_user TYPE ztuser_cl2t4,
      lv_count TYPE i.

* 1. 사용자 테이블 데이터 읽기
SELECT * FROM ztuser_cl2t4 INTO TABLE lt_user.

IF lt_user IS INITIAL.
  WRITE '사용자 데이터가 없습니다.'. RETURN.
ENDIF.

* 2. 기존 로그 데이터 삭제
DELETE FROM ztclasslog_cl2t4.

* 랜덤 객체 생성 (기간 및 랜덤 ID용)
DATA(lo_rand) = cl_abap_random_int=>create(
    seed = CONV i( sy-uzeit )
    min  = 1
    max  = 100 ).

* 3. 사용자별 로그 생성
LOOP AT lt_user INTO ls_user.
  CLEAR ls_log.
  lv_count = lv_count + 1.

  " CLS_LOG 전용 ID 생성
  ls_log-cls_id = |L{ lv_count WIDTH = 5 ALIGN = RIGHT PAD = '0' }|.
  ls_log-user_id = ls_user-user_id.

  " --- 강의 ID(CLS_ID) 할당 규칙 ---
  " USER_ID의 첫 글자에 따라 분기
  IF ls_user-user_id(1) = 'C'.
    " C로 시작하면 70번 강의 (임의로 CHAR6 형식에 맞춤)
    ls_log-cls_id = '000070'.
    ls_log-s_start = '20251021'.
    ls_log-s_end = '20260715'.
  ELSEIF ls_user-user_id(1) = 'B'.
    " B로 시작하면 69번 강의
    ls_log-cls_id = '000069'.
    ls_log-s_start = '20251021'.
    ls_log-s_end = '20260715'.
  ELSE.
    " 그 외(T 등)는 10~50 사이 랜덤 강의
    DATA(lv_rnd_cls) = 10 + ( lo_rand->get_next( ) MOD 41 ).
    ls_log-cls_id = |{ lv_rnd_cls WIDTH = 6 ALIGN = RIGHT PAD = '0' }|.
    " --- 수강 기간 설정 (S_START, S_END) ---
    " 시작일: 2025년 중 랜덤 날짜
    DATA(lv_start_offset) = lo_rand->get_next( ) MOD 200.
    ls_log-s_start = CONV dats( '20250101' ) + lv_start_offset.

    " 종료일: 시작일로부터 30~90일 뒤
    DATA(lv_duration) = 30 + ( lo_rand->get_next( ) MOD 61 ).
    ls_log-s_end = ls_log-s_start + lv_duration.

  ENDIF.



  APPEND ls_log TO lt_log.
ENDLOOP.

* 4. DB 삽입
INSERT ztclasslog_cl2t4 FROM TABLE lt_log.

IF sy-subrc = 0.
  WRITE: / |{ lv_count }건의 강의 로그가 생성되었습니다.|.
ELSE.
  WRITE: / '데이터 삽입 중 오류가 발생했습니다.'.
ENDIF.
