*&---------------------------------------------------------------------*
*& Report ZEDUPROG_GP3
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZEDUPROG_GP3.

"1번 : 한 학생이 여러 수업을 듣는 것을 확인하는 코드
PARAMETERS: pa_stu TYPE CHAR10.


DATA: BEGIN OF gs_view,
  stu_name TYPE ZSESTUDENT_GP3-st_name,
  lec_name TYPE ZSESESSION_GP3-lecname,
  lec_start TYPE ZSESCHEDULE_GP3-startdat,
  lec_end TYPE ZSESCHEDULE_GP3-enddat,
  END OF gs_view.

DATA: gt_myt LIKE TABLE OF gs_view.

SELECT a~st_name, c~lecname, b~startdat, b~enddat
  INTO TABLE @gt_myt
  FROM ZSESTUDENT_GP3 AS a
    " 1차 조인
    LEFT OUTER JOIN ZSESCHEDULE_GP3 AS b
      ON a~st_id = b~st_id
    LEFT OUTER JOIN ZSESESSION_GP3 AS c
        ON b~lecid = c~lecid
  WHERE a~st_id = @pa_stu. "

IF sy-subrc = 0.
  cl_demo_output=>display( gt_myt ).
ENDIF.

"2번 : 한 강사가 어떤 수업에는 메인강사이고 어떤 수업에서는 보조강사인 경우

PARAMETERS: pa_tchr TYPE CHAR6.

DATA: BEGIN OF gs_view2,
  tchr_name TYPE ZSETEACHER_GP3-tc_name,
  lec_name TYPE ZSESESSION_GP3-lecname,
  lec_start TYPE ZTHISTORY_GP3-start_dat,
  lec_end TYPE ZTHISTORY_GP3-end_dat,
  tchr_type TYPE ZTHISTORY_GP3-tc_type,
  END OF gs_view2.

DATA: gt_myt2 LIKE TABLE OF gs_view2.

SELECT a~tc_name, c~lecname, b~start_dat, b~end_dat, b~tc_type
  INTO TABLE @gt_myt2
  FROM ZSETEACHER_GP3 AS a
    " 1차 조인
    LEFT OUTER JOIN ZTHISTORY_GP3 AS b
      ON a~tc_id = b~tc_id
    LEFT OUTER JOIN ZSESESSION_GP3 AS c
        ON b~lec_id = c~lecid
  WHERE a~tc_id = @pa_tchr.

IF sy-subrc = 0.
  cl_demo_output=>display( gt_myt2 ).
ENDIF.


"3번 : 한 학생이 교재를 하루에 2번 재발급 받은 경우를 확인

PARAMETERS: pa_stu2 TYPE CHAR10.

DATA: BEGIN OF gs_view3,
  stu_name TYPE ZSESTUDENT_GP3-st_name,
  ele_name TYPE ZSEEQUIP_GP3-elename,
  ele_price TYPE ZSEEQUIP_GP3-eleprice,
  provdate TYPE ZSESTUEQUIP_GP3-s_provdate,
  enddate TYPE ZSESTUEQUIP_GP3-s_return,
  status TYPE ZSESTUEQUIP_GP3-status,
  END OF gs_view3.

DATA: gt_myt3 LIKE TABLE OF gs_view3.

SELECT a~st_name, c~elename, c~eleprice, b~s_provdate, b~s_return, b~status
  INTO TABLE @gt_myt3
  FROM ZSESTUDENT_GP3 AS a
    " 1차 조인
    LEFT OUTER JOIN ZSESTUEQUIP_GP3 AS b
      ON a~st_id = b~st_id
    LEFT OUTER JOIN ZSEEQUIP_GP3 AS c
        ON b~elecode = c~elecode
  WHERE a~st_id = @pa_stu2.

IF sy-subrc = 0.
  cl_demo_output=>display( gt_myt3 ).
ENDIF.



"4번 : 한 학생이 어떤 교육과정의 몇 반 몇 조야??

PARAMETERS: pa_stu3 TYPE CHAR10.

DATA: BEGIN OF gs_view4,
  stu_name TYPE ZSESTUDENT_GP3-st_name,
  lec_name TYPE ZSESESSION_GP3-lecname,
  lec_info TYPE ZSESESSION_GP3-lecinfo,
  class_num TYPE ZSEGROUP_GP3-class_id,
  gp_num TYPE ZSEGROUP_GP3-group_num,
  gp_start TYPE ZSEGROUPACT_GP3-gp_start,
  gp_end TYPE ZSEGROUPACT_GP3-gp_end,
  END OF gs_view4.

DATA: gt_myt4 LIKE TABLE OF gs_view4.

SELECT a~st_name, d~lecname, d~lecinfo, c~class_id, c~group_num, b~gp_start, b~gp_end
  INTO TABLE @gt_myt4
  FROM ZSESTUDENT_GP3 AS a
    " 1차 조인
    LEFT OUTER JOIN ZSEGROUPACT_GP3 AS b
      ON a~st_id = b~st_id
    LEFT OUTER JOIN ZSEGROUP_GP3 AS c
        ON b~gp_id = c~gp_id
    LEFT OUTER JOIN ZSESESSION_GP3 AS d
          ON d~lecid = c~lecid
  WHERE a~st_id = @pa_stu3.

IF sy-subrc = 0.
  cl_demo_output=>display( gt_myt4 ).
ENDIF.
