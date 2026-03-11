*&---------------------------------------------------------------------*
*& Report ZPROGB30_0033
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZPROGB30_0033.

*DATA: gt_scarr TYPE TABLE OF scarr,
*      gs_scarr LIKE LINE OF gt_scarr.

*" 구문법
*SELECT *
*  INTO TABLE gt_scarr
*  FROM scarr
*  "CLIENT SPECIFIED
*  "WHERE mandt BETWEEN '000' AND '900'
*  "WHERE mandt = '100'
*  .
*
*" 신문법
*SELECT *
*  INTO TABLE @gt_scarr
*  FROM scarr
*  USING CLIENT '000'
*  .
*
*WRITE:/ 'MANDT',
*      15 'CARRID',
*      30  'CARRNAME'.
*
*LOOP AT gt_scarr INTO gs_scarr.
*  WRITE:/ gs_scarr-mandt,
*        15 gs_scarr-carrid,
*        30 gs_scarr-carrname.
*ENDLOOP.

**********************************************************************

*DATA : gt_scustom TYPE TABLE OF ztscustom_b30,
*      gs_scustom TYPE ztscustom_b30.
*
*" DELETE FROM ztscustom_b30.
*
**SELECT SINGLE *
**  FROM scustom
**  INTO gs_scustom
**  WHERE ID = 1.
*
**SELECT *
**  FROM scustom
**  INTO TABLE gt_scustom
**  WHERE id BETWEEN 1 AND 70.
**
**"work area와 from을 이용해 update
**gs_scustom-id = 1.
**gs_scustom-name = 'Change name'.
**UPDATE ztscustom_b30 FROM gs_scustom.
*
*"set, where 절을 이용한 단일레코드 변경
**gs_scustom-id = 2.
**gs_scustom-name = 'Second Change!'.
**UPDATE ztscustom_b30
**  SET name = gs_scustom-name
**      street = 'hihi'
**  WHERE id = gs_scustom-id.
*
*"다중레코드 변경
**gs_scustom-name = '여러건 변경하기!'.
**
**UPDATE ztscustom_b30
**  SET name = gs_scustom-name
**  WHERE id BETWEEN 1 AND 20.
*
**SELECT *
**  FROM scustom
**  INTO TABLE gt_scustom
**  WHERE id BETWEEN 1 AND 20.
*
*" 실습
*UPDATE ztscustom_b30
*  SET form = 'My form'
*      city = 'Walldorf'
*      country = 'DE'
*  WHERE id BETWEEN 10 AND 20.
*
*SELECT *
*  INTO TABLE gt_scustom
*  FROM scustom
*  WHERE id BETWEEN 10 AND 20.
*
*LOOP AT gt_scustom INTO gs_scustom.
*  gs_scustom-form = 'My form2'.
*  gs_scustom-city = 'Walldorf2'.
*  gs_scustom-country = 'DE'.
*
*  MODIFY gt_scustom FROM gs_scustom.
*ENDLOOP.
*
*UPDATE ztscustom_b30 FROM TABLE gt_scustom.
*
*IF sy-subrc = 0.
**   INSERT INTO ztscustom_b30 VALUES gs_scustom.
**   INSERT ztscustom_b30 FROM gs_scustom.
*
*  " 여러건 레코드 생성
**  INSERT ztscustom_b30 FROM TABLE gt_scustom
**    ACCEPTING DUPLICATE KEYS. "이거 없으면 덤프난다-> 있으면 키가 겹치는 경우 sy-subrc에 4가 들어옴.
*
*  "여러건 레코드 변경
**  UPDATE ztscustom_b30 FROM TABLE gt_scustom.
*  IF sy-subrc = 0.
*    WRITE: '성공'.
*  ELSE.
*    WRITE: '실패'.
*  ENDIF.
*ENDIF.

**********************************************************************

*DATA : gt_scustom TYPE TABLE OF ztscustom_b30,
*      gs_scustom TYPE ztscustom_b30.

*SELECT SINGLE *
*  FROM scustom
*  INTO gs_scustom
*  WHERE id = 1.
*
*gs_scustom-id = 500. " 없는 데이터에 대해서는 추가가 일어난다.
*gs_scustom-form = '변경~'.
*gs_scustom-name = 'Modify 변경~'.
*
*MODIFY ztscustom_b30 FROM gs_scustom.

"기존에 존재하는 1~5번 데이터 조회
*SELECT *
*  INTO TABLE gt_scustom
*  FROM ztscustom_b30
*  WHERE ID BETWEEN 1 AND 5.
*" 기존 1~5번 데이터에 대해 name 필드 변경
*gs_scustom-name = 'modify name'.
*MODIFY gt_scustom FROM gs_scustom TRANSPORTING name WHERE id <> space.
*
*" 추가로 데이터를 붙여 넣음.
*SELECT *
*  APPENDING TABLE gt_scustom
*  FROM scustom
*  WHERE ID IN ( 193, 195, 197 ).
*
*"전체 수정
*MODIFY ztscustom_b30 FROM TABLE gt_scustom.

**********************************************************************
* delete
*gs_scustom-id = 1.
*DELETE ztscustom_b30 FROM gs_scustom.

*DELETE FROM ztscustom_b30 WHERE id = 2.

*DELETE FROM ztscustom_b30. "전체 삭제 (주의)!!!!

*SELECT *
*  iNTO TABLE gt_scustom
*  FROM ztscustom_b30
*  WHERE id <= 50.
*
*DELETE ztscustom_b30 FROM TABLE gt_scustom.

*DELETE FROM ztscustom_b30 WHERE id BETWEEN 55 AND 60.
*
*IF sy-subrc = 0.
*  MESSAGE 'Success' TYPE 'I'.
*ELSE.
*  MESSAGE 'fail' TYPE 'I'.
**  ROLLBACK WORK. " 롤백할 수 있음
*ENDIF.

**********************************************************************

DATA : gt_scustom TYPE TABLE OF ztscustom_b30,
      gs_scustom TYPE ztscustom_b30.

DELETE FROM ztscustom_b30. "전체 삭제 (주의)!!!!

SELECT *
  FROM scustom
  INTO TABLE gt_scustom
  WHERE id BETWEEN 1 AND 30.

INSERT ztscustom_b30 FROM TABLE gt_scustom.

UPDATE ztscustom_b30 SET name = 'First update!!!!!!!!!!' WHERE id = 3.

COMMIT WORK. " LUW가 종료되면서, 이전에 있던 update 구문들

UPDATE ztscustom_b30 SET name = 'Second update!!!!!!!!!!' WHERE id = 2.

UPDATE ztscustom_b30 SET name = 'Third update!!!!!!!!!!' WHERE id = 1.

ROLLBACK WORK. "해당 LUW에 있던 변경사항들 다 취소됨.

IF sy-subrc = 0.
  WRITE: '성공'.
  ELSE.
    WRITE: '실패'.
ENDIF.
