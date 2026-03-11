REPORT ZGETDATA2_B30.

" 여기는 그냥 복사해둔 거라 나중에 걍 지우고 써도 됨

DATA: lt_insert TYPE TABLE OF zb30employ.

" 1. 데이터 조회
SELECT *
  FROM /lrn/employ_dep
  INTO TABLE @DATA(gt_table).

" 필드명이 같은 것끼리만 매핑해서 복사
MOVE-CORRESPONDING gt_table TO lt_insert.

IF sy-subrc = 0.
  " 2. 대상 테이블 데이터 삭제
  DELETE FROM zb30employ.
  INSERT zb30employ FROM TABLE @lt_insert.
  IF sy-subrc = 0.
    COMMIT WORK. " 데이터베이스 변경사항 확정
    WRITE '데이터 복사 성공'.
  ELSE.
    ROLLBACK WORK.
    WRITE '데이터 삽입 실패'.
  ENDIF.
ENDIF.
