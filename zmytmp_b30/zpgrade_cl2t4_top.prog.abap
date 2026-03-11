*&---------------------------------------------------------------------*
*& Include          ZPGRADE_CL2T4_TOP
*&---------------------------------------------------------------------*

DATA: gs_grade TYPE ZTGRADE_CL2T4.

DATA: ok_code TYPE sy-ucomm,
      go_cont TYPE REF TO cl_gui_custom_container,
      go_alv TYPE REF TO cl_gui_alv_grid,
      gs_layout TYPE lvc_s_layo,
      gt_fcat TYPE lvc_t_fcat,
      gs_fcat TYPE lvc_s_fcat,
      gt_sorter TYPE lvc_t_sort,
      gs_sorter TYPE lvc_s_sort,
      gs_filter_gd TYPE lvc_s_filt,
      gt_filter_gd TYPE lvc_t_filt.


DATA: BEGIN OF gs_grade_data.
        DATA: user_id LIKE gs_grade-user_id,
              user_name TYPE ztuser_cl2t4-user_name,
              crs_name TYPE ZVCLSINFO_CL2T4-cls_name,
              ssn_id TYPE ZVCLSINFO_CL2T4-ssn_id,
              cls_name TYPE ZVCLSINFO_CL2T4-cls_name,
              test_id LIKE gs_grade-test_id,
              test_name TYPE zttest_cl2t4-test_name,
              test_date TYPE zttest_cl2t4-test_date,
              end_point TYPE zttest_cl2t4-end_point,
              point LIKE gs_grade-point,
              lt_scol  TYPE lvc_t_scol,
      END OF gs_grade_data,
      gt_grade_data LIKE TABLE OF gs_grade_data,
      ls_scol TYPE lvc_s_scol.

* class데이터
DATA: go_cont_cls TYPE REF TO cl_gui_custom_container,
      go_alv_cls TYPE REF TO cl_gui_alv_grid,
      gs_layout_cls TYPE lvc_s_layo,
      gs_fcat_cls TYPE lvc_s_fcat,
      gt_fcat_cls TYPE lvc_t_fcat,
      gs_filter TYPE lvc_s_filt,
      gt_filter TYPE lvc_t_filt.

DATA: BEGIN OF gs_class_data.
        DATA:
          cls_id TYPE  ZVCLSINFO_CL2T4-cls_id,
          crs_name TYPE ZVCLSINFO_CL2T4-crs_name,
          ssn_id TYPE ZVCLSINFO_CL2T4-ssn_id,
          cls_name TYPE ZVCLSINFO_CL2T4-cls_name,
          ssn_start TYPE ZVCLSINFO_CL2T4-ssn_start,
          ssn_end TYPE ZVCLSINFO_CL2T4-ssn_end,
       END OF gs_class_data,
       gt_class_data LIKE TABLE OF gs_class_data.
"test 정보
DATA: gs_test_data TYPE zttest_cl2t4,
      gt_test_data LIKE TABLE OF gs_test_data,
      gs_test_dropdown LIKE gs_test_data,
      TEST_INPUT TYPE string.

* grading 데이터
DATA: gt_grade_data2 LIKE TABLE OF gs_grade_data,
      go_cont_gd TYPE REF TO cl_gui_custom_container,
      go_alv_gd TYPE REF TO cl_gui_alv_grid,
      gs_layout_gd TYPE lvc_s_layo,
      gs_fcat_gd TYPE lvc_s_fcat,
      gt_fcat_gd TYPE lvc_t_fcat.

"권한
DATA: user_acc TYPE c LENGTH 1.


SELECTION-SCREEN BEGIN OF BLOCK blk WITH FRAME TITLE text-001.
  SELECT-OPTIONS: so_user FOR gs_grade-user_id,
                  so_test FOR gs_grade-test_id.
SELECTION-SCREEN END OF BLOCK blk.
