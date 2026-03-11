*&---------------------------------------------------------------------*
*& Report ZPROGB30_0034
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZPROGB30_0034.

*CALL FUNCTION 'ENQUEUE_EZ_WORKB30'
* EXPORTING
*   MODE_ZDBWORK_B30       = 'E'
*   MANDT                  = SY-MANDT
*   WORKNO                 = 1
**   X_WORKNO               = ' '
**   _SCOPE                 = '2'
**   _WAIT                  = ' '
**   _COLLECT               = ' '
* EXCEPTIONS
*   FOREIGN_LOCK           = 1
*   SYSTEM_FAILURE         = 2
*   OTHERS                 = 3
*  .
*IF sy-subrc <> 0.
*  WRITE: '실패'.
*ELSE.
*  WRITE: '성공'.
*ENDIF.

*CALL FUNCTION 'DEQUEUE_ALL'. " 모든 락 해제

**********************************************************************
* ROLLBACK, COMMIT WORK 관련

DATA : gt_scustom TYPE TABLE OF ztscustom_b30,
      gs_scustom TYPE ztscustom_b30.

*DELETE FROM ztscustom_b30. "전체 삭제 (주의)!!!!
*
*SELECT *
*  FROM scustom
*  INTO TABLE gt_scustom
*  WHERE id BETWEEN 1 AND 30.
*
*INSERT ztscustom_b30 FROM TABLE gt_scustom.
*
*UPDATE ztscustom_b30 SET name = 'First update!!!!!!!!!!' WHERE id = 3.
*
*COMMIT WORK. " LUW가 종료되면서, 이전에 있던 update 구문들
*
*UPDATE ztscustom_b30 SET name = 'Second update!!!!!!!!!!' WHERE id = 2.
*
*UPDATE ztscustom_b30 SET name = 'Third update!!!!!!!!!!' WHERE id = 1.
*
*ROLLBACK WORK. "해당 LUW에 있던 변경사항들 다 취소됨.
*
*IF sy-subrc = 0.
*  WRITE: '성공'.
*  ELSE.
*    WRITE: '실패'.
*ENDIF.


DELETE FROM ztscustom_b30. "전체 삭제 (주의)!!!!

SELECT *
  FROM scustom
  INTO TABLE gt_scustom
  WHERE id BETWEEN 1 AND 30.

INSERT ztscustom_b30 FROM TABLE gt_scustom.

COMMIT WORK.

PERFORM update_1 ON COMMIT.
PERFORM update_2 ON COMMIT.

COMMIT WORK.
*&---------------------------------------------------------------------*
*& Form update_1
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM update_1 .
  LOOP AT gt_scustom INTO gs_scustom.
    gs_scustom-name = 'Hong2'.
    MODIFY gt_scustom FROM gs_scustom.
  ENDLOOP.
  " db update
  MODIFY ztscustom_b30 FROM TABLE gt_scustom.
  IF sy-subrc = 0.
    WRITE: 'update 1번 성공'.
    ELSE.
      MESSAGE 'update 1번 실패' TYPE 'A'. " ROLLBACK
  ENDIF.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form update_2
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM update_2 .
  READ TABLE gt_scustom INTO gs_scustom INDEX 10.

  gs_scustom-id = 999. " 일부러 실패시키기 위함

  gs_scustom-name = 'Hong Gildong~~222222'.
  UPDATE ztscustom_b30 SET name = gs_scustom-name WHERE id = gs_scustom-id.

  IF sy-subrc = 0.
    WRITE: 'Update 2번 성공'.
    ELSE.
      MESSAGE 'update 2번 실패' TYPE 'A'.
  ENDIF.
ENDFORM.
