*&---------------------------------------------------------------------*
*& Report YPROGB30_MAKEDATA2
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT YPROGB30_MAKEDATA2.

"user table 채우기

*DATA: lt_user TYPE TABLE OF ztuser_cl2t4,
*      ls_user TYPE ztuser_cl2t4.
*
** 1. 기초 데이터 정의
*DATA(lt_last_names)  = VALUE stringtab( ( `김` ) ( `이` ) ( `박` ) ( `최` ) ( `정` ) ( `강` ) ( `조` ) ( `한` ) ( `허` ) ).
*DATA(lt_first_names) = VALUE stringtab( ( `민수` ) ( `지혜` ) ( `현우` ) ( `서연` ) ( `도윤` ) ( `하은` ) ( `지민` ) ( `윤아` ) ).
*DATA(lt_status)      = VALUE stringtab( ( `M` ) ( `S` ) ( `A` ) ( `E` ) ( `F` ) ). " M,S(강사), A,E,F(학생)
*
** 랜덤 생성을 위한 객체
*DATA(lo_rand) = cl_abap_random_int=>create(
*    seed = CONV i( cl_abap_context_info=>get_system_time( ) )
*    min  = 0
*    max  = 100 ).
*
*
** 2. 기존 데이터 삭제 (연습을 위해 초기화)
**DELETE FROM ztuser_cl2t4.
*
** 3. 130명의 데이터 생성 (기존 30명 + 추가 100명)
*DO 40 TIMES.
*  DATA(lv_index) = sy-index.
*  CLEAR ls_user.
*
*  " --- 상태 결정 (USER_STATUS) ---
*  " 1~30번은 고르게 배분, 그 이후는 랜덤하게 결정
*  ls_user-user_status = lt_status[ ( lo_rand->get_next( ) MOD 5 ) + 1 ].
*
*
*  " --- USER_ID 규칙 적용 ---
*    " 규칙 2 & 3: 추가 100명 중 강사는 T, 학생은 C(예시)로 시작
*  IF ls_user-user_status = 'M' OR ls_user-user_status = 'S'.
*    ls_user-user_id = |T{ lv_index WIDTH = 5 ALIGN = RIGHT PAD = '0' }|.
*  ELSE.
*    ls_user-user_id = |C{ lv_index WIDTH = 5 ALIGN = RIGHT PAD = '0' }|.
*  ENDIF.
*
*  " --- 이름 및 기타 정보 ---
*  ls_user-user_name = |{ lt_last_names[ ( lo_rand->get_next( ) MOD 7 ) + 1 ] }{ lt_first_names[ ( lo_rand->get_next( ) MOD 6 ) + 1 ] }|.
*
*  ls_user-user_phone = |010-{ 1000 + lv_index }-{ 5000 + lo_rand->get_next( ) }|.
*  ls_user-user_birth = |{ 1980 + ( lo_rand->get_next( ) MOD 25 ) }0101|.
*  ls_user-user_address = |Seoul, Sector { lo_rand->get_next( ) MOD 10 }|.
*
*  APPEND ls_user TO lt_user.
*ENDDO.
*
** 4. 데이터 저장
*INSERT ztuser_cl2t4 FROM TABLE lt_user.
*
*IF sy-subrc = 0.
*  WRITE: / '총 40명의 데이터가 규칙에 맞게 생성되었습니다.'.
*ELSE.
*  WRITE: / '중복된 ID가 존재하거나 데이터 입력에 실패했습니다.'.
*ENDIF.

**********************************************************************
" attend table

DATA: lt_attend TYPE TABLE OF ztattend_cl2t4, " 출석 테이블명에 맞게 수정하세요
      ls_attend TYPE ztattend_cl2t4,
      lt_user   TYPE TABLE OF ztuser_cl2t4,
      ls_user   TYPE ztuser_cl2t4,
      lv_date   TYPE dats,
      lv_count  TYPE i VALUE 0.

* 1. 사용자 테이블에서 대상자 불러오기
SELECT * FROM ztuser_cl2t4 INTO TABLE lt_user.

IF lt_user IS INITIAL.
  WRITE: / '사용자 데이터가 없습니다. 먼저 사용자 데이터를 생성하세요.'.
  RETURN.
ENDIF.

* 2. 기존 출석 데이터 삭제 (초기화)
DELETE FROM ztattend_cl2t4.

* 랜덤 객체 생성 (1~100 사이의 값 활용)
DATA(lo_rand) = cl_abap_random_int=>create(
    seed = CONV i( sy-uzeit )
    min  = 1
    max  = 100 ).

* 3. 날짜 루프: 2025년 10월 21일부터 오늘(sy-datum)까지
lv_date = '20251021'.
DATA: lv_day LIKE scal-indicator.

WHILE lv_date <= sy-datum.

  " --- 요일 계산 (함수 모듈 사용) ---
  " 결과값: 1(월), 2(화), ..., 6(토), 7(일)
  CALL FUNCTION 'DATE_COMPUTE_DAY'
    EXPORTING
      date = lv_date
    IMPORTING
      day  = lv_day.

  " 주말 제외 (토요일=6, 일요일=7)
  IF lv_day = 6 OR lv_day = 7.
    lv_date = lv_date + 1.
    CONTINUE.
  ENDIF.

  " 4. 사용자별 루프
  LOOP AT lt_user INTO ls_user.
    CLEAR ls_attend.

    lv_count = lv_count + 1.

    " ATTEND_ID: 순차적 생성
    ls_attend-attend_id   = |{ lv_count WIDTH = 6 ALIGN = RIGHT PAD = '0' }|.
    ls_attend-user_id     = ls_user-user_id.
    ls_attend-attend_date = lv_date.

    " 5. 출석 상태 결정 (확률 로직)
    DATA(lv_prob) = lo_rand->get_next( ).

    IF lv_prob <= 80.
      " 80% 확률로 출석(A)
      ls_attend-attend_status = 'A'. " ATTEND_STATUS 필드가 SESSION_ID 뒤에 있다고 가정
    ELSEIF lv_prob <= 85.
      ls_attend-attend_status = 'B'. " 5% 조퇴
    ELSEIF lv_prob <= 90.
      ls_attend-attend_status = 'L'. " 5% 지각
    ELSEIF lv_prob <= 95.
      ls_attend-attend_status = 'N'. " 5% 결석
    ELSE.
      ls_attend-attend_status = 'P'. " 5% 공결
    ENDIF.

    " 주의: 제시해주신 테이블 구조에는 상태 필드명이 명시되지 않아
    " 임의로 SESSION_ID 자리에 넣거나 필드를 추가해야 할 수 있습니다.
    " 만약 STATUS 필드가 따로 있다면 해당 필드명을 사용하세요.

    APPEND ls_attend TO lt_attend.
  ENDLOOP.

  lv_date = lv_date + 1.
ENDWHILE.

* 6. 데이터 삽입
INSERT ztattend_cl2t4 FROM TABLE lt_attend.

IF sy-subrc = 0.
  WRITE: / |{ lv_count }건의 출석 데이터가 생성되었습니다.|.
ELSE.
  WRITE: / '데이터 생성 중 오류가 발생했습니다.'.
ENDIF.
