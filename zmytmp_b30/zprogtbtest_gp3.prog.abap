*&---------------------------------------------------------------------*
*& Report ZPROGTBTEST_GP3
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zprogtbtest_gp3.

*" 1. 원하는 직원의 정보를 출력해보자.
*PARAMETERS: gv_id1 TYPE zpoutrangp3-emp_id OBLIGATORY.
*DATA: gs_emp TYPE zpouempygp3.
*
*SELECT SINGLE *
*  FROM zpouempygp3
*  INTO gs_emp
*  WHERE emp_id = gv_id1.
*
*WRITE:/ gs_emp-emp_id,
*        gs_emp-emp_name,
*        gs_emp-start_date,
*        gs_emp-end_date,
*        gs_emp-resign_reason,
*        gs_emp-status.
*
*" 2. 원하는 부서의 정보
*
*
*" 3. 한 직원의 부서 이동 관련 정보 모두 출력
*DATA: gt_ttab TYPE TABLE OF zpoutrangp3.
*SELECT *
*  FROM zpoutrangp3
*  INTO TABLE gt_ttab
*  WHERE emp_id = gv_id1.

*IF sy-subrc = 0.
*  cl_demo_output=>display( gt_ttab ).
*ENDIF.

 "4. 퇴사자 조회
DATA: gt_rtab TYPE TABLE OF zpouempygp3.

SELECT *
  FROM zpouempygp3
  INTO TABLE gt_rtab
  WHERE status = 'R'.

IF sy-subrc = 0.
  cl_demo_output=>display( gt_rtab ).
ENDIF.


*
*DATA: BEGIN OF gs_closed,
*  en TYPE zpouempygp3-emp_name,
*  dn TYPE zpoudeptgp3-dept_name,
*  rr TYPE zpouempygp3-resign_reason,
*  END OF gs_closed.
*
*DATA: gt_myt LIKE TABLE OF gs_closed.
*
*SELECT a~emp_name, c~dept_name, a~resign_reason
*  INTO TABLE @gt_myt
*  FROM zpouempygp3 AS a
*    " 1차 조인
*    LEFT OUTER JOIN zpoutrangp3 AS b
*      ON a~emp_id = b~emp_id
*    " 2차 조인
*    LEFT OUTER JOIN zpoudeptgp3 AS c
*      ON b~dept_id = c~dept_id
*  WHERE a~status = 'R'. " 퇴사자만 조회
*
*IF sy-subrc = 0.
*  cl_demo_output=>display( gt_myt ).
*ENDIF.
