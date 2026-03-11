*&---------------------------------------------------------------------*
*& Include          ZPATTEND_CL2T4_TOP
*&---------------------------------------------------------------------*

TABLES: sscrfields.

DATA: go_docking TYPE REF TO cl_gui_docking_container,
      go_alv TYPE REF TO cl_gui_alv_grid,
      gs_layout TYPE lvc_s_layo,
      gs_filter TYPE lvc_s_filt,
      gt_filter TYPE lvc_t_filt,
      gs_fcat TYPE lvc_s_fcat,
      gt_fcat TYPE lvc_t_fcat,
      gs_sorter TYPE lvc_s_sort,
      gt_sorter TYPE lvc_t_sort,
      gs_cell_style TYPE lvc_s_styl,
      gv_edit_mode TYPE c.

DATA: BEGIN OF gs_att_data,
        attend_id TYPE ZTATTEND_CL2T4-attend_id,
        user_id TYPE ZTATTEND_CL2T4-user_id,
        user_name TYPE ZVATTINFO_CL2T4-user_name,
        crs_name  TYPE ZVCLSINFO_CL2T4-crs_name,
        ssn_id TYPE ZVCLSINFO_CL2T4-ssn_id,
        cls_name TYPE ZVCLSINFO_CL2T4-cls_name,
        attend_date TYPE ZVATTINFO_CL2T4-attend_date,
        attend_status TYPE ZVATTINFO_CL2T4-attend_status,
        attend_stat_txt TYPE string,
        it_cell_style TYPE lvc_t_styl, "버튼 스타일 등을 관리
        lt_scol TYPE lvc_t_scol,
      END OF gs_att_data,
      gt_att_data LIKE TABLE OF gs_att_data,
      ls_scol TYPE lvc_s_scol.

"지원금 계산에 필요한 변수들
DATA: gs_selected LIKE gs_att_data,
      ok_code TYPE sy-ucomm,
      go_cont_rd TYPE REF TO cl_gui_custom_container,
      go_alv_rd TYPE REF TO cl_gui_alv_grid,
      gs_layout_rd TYPE lvc_s_layo,
      gs_fcat_rd TYPE lvc_s_fcat,
      gt_fcat_rd TYPE lvc_t_fcat,
      BEGIN OF gs_round_data
        .INCLUDE TYPE ztsubsinfo_cl2t4.
        DATA: total_sub LIKE ztsubsinfo_cl2t4-subsidy,
      END OF gs_round_data,
      gt_round_data LIKE TABLE OF gs_round_data.

" 권한을 위한 변수
DATA: user_acc TYPE c LENGTH 1.


*SELECTION-SCREEN BEGIN OF BLOCK blk1 WITH FRAME TITLE text-001.
*  SELECTION-SCREEN BEGIN OF LINE.
*    SELECTION-SCREEN COMMENT 1(8) TEXT-002.
*    PARAMETERS: pa_uid LIKE gs_att_data-user_id.
*    SELECTION-SCREEN COMMENT 20(4) TEXT-003.
*    PARAMETERS: pa_name LIKE gs_att_data-user_name.
*    SELECTION-SCREEN COMMENT 70(7) TEXT-004.
*    PARAMETERS: pa_stat LIKE gs_att_data-attend_status AS LISTBOX VISIBLE LENGTH 15.
*  SELECTION-SCREEN END OF LINE.
*
*
*  SELECT-OPTIONS:
*    so_crs FOR gs_att_data-crs_name,
*    so_ssn FOR gs_att_data-ssn_id,
*    so_cls FOR gs_att_data-cls_name,
*    so_fdt FOR gs_att_data-attend_date.
*
*  SELECTION-SCREEN SKIP 1.
*
*  SELECTION-SCREEN BEGIN OF LINE.
*   SELECTION-SCREEN PUSHBUTTON pos_low(20) btn_text USER-COMMAND SEARCH.
*   SELECTION-SCREEN PUSHBUTTON pos_high(20) rst_text USER-COMMAND RESET.
*  SELECTION-SCREEN END OF LINE.
*SELECTION-SCREEN END OF BLOCK blk1.

SELECTION-SCREEN BEGIN OF BLOCK blk1 WITH FRAME TITLE text-001.

  " 개별 필드를 세로로 나열 (BEGIN OF LINE 제거)
  PARAMETERS: pa_uid  LIKE gs_att_data-user_id,
              pa_name LIKE gs_att_data-user_name,
              pa_stat LIKE gs_att_data-attend_status AS LISTBOX VISIBLE LENGTH 15.

  " 구분선 효과 (생략 가능)
  SELECTION-SCREEN ULINE.

  " Select-Options (자동으로 세로 배치됨)
  SELECT-OPTIONS: so_crs FOR gs_att_data-crs_name,
                  so_ssn FOR gs_att_data-ssn_id,
                  so_cls FOR gs_att_data-cls_name,
                  so_fdt FOR gs_att_data-attend_date.

  SELECTION-SCREEN SKIP 1.

  " 버튼만 한 줄에 나란히 배치
  SELECTION-SCREEN BEGIN OF LINE.
    SELECTION-SCREEN PUSHBUTTON 33(15) btn_text USER-COMMAND search.
    SELECTION-SCREEN PUSHBUTTON 50(15) rst_text USER-COMMAND reset.
  SELECTION-SCREEN END OF LINE.

SELECTION-SCREEN END OF BLOCK blk1.
