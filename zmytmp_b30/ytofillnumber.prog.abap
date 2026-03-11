*&---------------------------------------------------------------------*
*& Report YTOFILLNUMBER
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT YTOFILLNUMBER.

DATA: lt_insert TYPE TABLE OF zmemintt,
      ls_insert TYPE zmemintt.

*-- 1. 기존 데이터 삭제 (테스트를 위해 테이블을 비우고 싶을 경우)
DELETE FROM zmemintt.

*-- 2. 랜덤 숫자 생성 객체 준비
DATA(lo_random) = cl_abap_random_int=>create(
                    seed = cl_abap_random=>seed( )
                    min  = 1
                    max  = 10000 ).

*-- 3. 인터널 테이블에 3000개 먼저 쌓기
WHILE lines( lt_insert ) < 3000.
  ls_insert-num = lo_random->get_next( ).

  " 중복 방지를 위해 인터널 테이블 내 존재 여부 체크
  READ TABLE lt_insert WITH KEY num = ls_insert-num TRANSPORTING NO FIELDS.
  IF sy-subrc <> 0.
    APPEND ls_insert TO lt_insert.
  ENDIF.
ENDWHILE.

DATA: lv_num TYPE I VALUE 1.
WHILE lv_num < 30.
  " 중복 방지를 위해 인터널 테이블 내 존재 여부 체크
  ls_insert-num = lv_num.
  READ TABLE lt_insert WITH KEY num = ls_insert-num TRANSPORTING NO FIELDS.
  IF sy-subrc <> 0.
    APPEND ls_insert TO lt_insert.
  ENDIF.
  lv_num = lv_num + 1.
ENDWHILE.

*-- 4. DB 테이블(ZMEMINTT)에 한 번에 인서트
INSERT zmemintt FROM TABLE lt_insert.

IF sy-subrc = 0.
  COMMIT WORK. " 변경사항 확정
  MESSAGE '3000개의 데이터가 ZMEMINTT에 성공적으로 저장되었습니다.' TYPE 'S'.
ELSE.
  ROLLBACK WORK. " 오류 시 되돌리기
  MESSAGE '데이터 저장 중 오류가 발생했습니다.' TYPE 'E'.
ENDIF.
