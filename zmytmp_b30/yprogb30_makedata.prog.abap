*&---------------------------------------------------------------------*
*& Report YPROGB30_MAKEDATA
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT YPROGB30_MAKEDATA.

"2반 아이들의 정보 랜덤으로 저장해보자

DATA: lt_user TYPE TABLE OF ztuser_cl2t4,
      ls_user TYPE ztuser_cl2t4,
      lv_name TYPE string.

* 1. 기존 데이터 삭제 (중복 방지 및 초기화)
DELETE FROM ztuser_cl2t4.

* 2. 이미지 기반 성함 리스트 정의
DATA(lt_names) = VALUE stringtab(
  ( `강효창` ) ( `김동현` ) ( `김예원` ) ( `김지영` ) ( `김지호` )
  ( `김채환` ) ( `류우석` ) ( `박가을` ) ( `박민준` ) ( `박현우` )
  ( `신예찬` ) ( `엄영욱` ) ( `오세호` ) ( `오은지` ) ( `이상윤` )
  ( `이승아` ) ( `이원진` ) ( `이윤제` ) ( `이지수` ) ( `이지유` )
  ( `이혜빈` ) ( `정나연` ) ( `정주영` ) ( `정창균` ) ( `조주희` )
  ( `천승환` ) ( `최석민` ) ( `최정빈` ) ( `최지수` ) ( `한승준` )
).

* 3. 루프를 돌며 랜덤 데이터 생성
LOOP AT lt_names INTO lv_name.
  CLEAR ls_user.

  " ID 생성 (6자리 포맷: 000001, 000002...)
  ls_user-user_id    = |B{ sy-tabix WIDTH = 5 ALIGN = RIGHT PAD = '0' }|.
  ls_user-user_name  = lv_name.

  " 상태 (A: Active, I: Inactive 랜덤 배분)
  ls_user-user_status = 'A'. " 수강 중
*  CASE sy-tabix MOD 3.
*    WHEN 1. ls_user-user_status = 'A'. " 수강 중
*    WHEN 2. ls_user-user_status = 'E'. " 수료 완료
*    WHEN 0. ls_user-user_status = 'F'. " 중도 하차
*  ENDCASE.
*  ls_user-user_status = COND #( WHEN sy-tabix MOD 5 = 0 THEN 'I' ELSE 'A' ).

  " 전화번호 (규칙적인 랜덤 생성)
  ls_user-user_phone  = |010-{ 1000 + sy-tabix }-{ 5000 + sy-tabix }|.

  " 생일 (1990~2000년 사이로 골고루 분포)
  ls_user-user_birth  = |{ 1994 + ( sy-tabix MOD 11 ) }01{ ( sy-tabix MOD 28 ) + 1 WIDTH = 2 ALIGN = RIGHT PAD = '0' }|.

  " 주소 (간단한 예시)
  ls_user-user_address = |Seoul, Area { sy-tabix }|.

  APPEND ls_user TO lt_user.
ENDLOOP.

* 4. DB 테이블에 삽입
INSERT ztuser_cl2t4 FROM TABLE lt_user.

IF sy-subrc = 0.
  WRITE: / '30명의 데이터가 성공적으로 생성되었습니다.'.
ELSE.
  WRITE: / '데이터 생성 중 오류가 발생했습니다.'.
ENDIF.
