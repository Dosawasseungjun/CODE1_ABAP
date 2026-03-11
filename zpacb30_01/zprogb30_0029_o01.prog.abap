*&---------------------------------------------------------------------*
*& Include          ZPROGB30_0029_O01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Module STATUS_0100 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE status_0100 OUTPUT.
  SET PF-STATUS 'S100'.
  SET TITLEBAR 'T100' WITH sy-uname sy-datum sy-uzeit.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module INIT_ALV OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE init_alv OUTPUT.
  " 1. 100번 screen Layout에 Area 추가 (완료)
  " 2. 만약 Container가 만들어지기 전이라면, 객체 생성함
  " Cutstom Container 생성해서 area랑 연결
  IF go_cont IS INITIAL.
    CREATE OBJECT go_cont
      EXPORTING
        container_name              = 'AREA'
      EXCEPTIONS
        cntl_error                  = 1
        cntl_system_error           = 2
        create_error                = 3
        lifetime_error              = 4
        lifetime_dynpro_dynpro_link = 5
        OTHERS                      = 6.
    IF sy-subrc <> 0.
      MESSAGE 'Container 생성 중 오류!' TYPE 'E'.
    ENDIF.

    " 3. ALV Grid 객체 생성
    CREATE OBJECT go_alv
      EXPORTING
        i_parent          = go_cont
      EXCEPTIONS
        error_cntl_create = 1
        error_cntl_init   = 2
        error_cntl_link   = 3
        error_dp_create   = 4
        OTHERS            = 5.
    IF sy-subrc <> 0.
      MESSAGE 'ALV Grid 생성 중에 오류' TYPE 'E'.
    ENDIF.

*    gs_layout-grid_title = 'Booking List~'.
*  gs_layout-zebra = 'X'.
*  gs_layout-cwidth_opt = 'X'.
*  gs_layout-totals_bef = 'X'.
*  gs_layout-sel_mode = 'A'. "_, A, B, C, D 선택모드
*
*  gs_layout-excp_fname = 'EXCP_FLD'.
*  gs_layout-excp_led = 'X'.
*
*  gs_layout-info_fname = 'COL_FLD'. "어떤 필드에 컬러 정보를 넣었는지 알려주자.
*  gs_layout-ctab_fname = 'LT_SCOL'.
*
*  " gs_layout-no_toolbar = 'X'. "툴바를 안보이게
*
**  gs_layout-no_hgridln = 'X'. "가로 세로 그리드 없애기
**  gs_layout-no_vgridln = 'X'.
*
*  gs_layout-stylefname = 'IT_CELL_STYLE'.

    PERFORM set_layout USING:
          'GRID_TITLE' 'Booking List',
          'CWIDTH_OPT' 'X',
          'TOTALS_BEF' 'X',
          'SEL_MODE' 'X',
          'EXCP_FNAME' 'EXCP_FLD',
          'EXCP_LED' 'X',
          'INFO_FNAME' 'COL_FLD',
          'CTAB_FNAME' 'LT_SCOL',
          'STYLEFNAME' 'IT_CELL_STYLE'
          .
    PERFORM set_sorter.
    PERFORM set_uifunc.
    PERFORM set_fieldcat USING:
    'S'  'FIELDNAME'  'CANCELLED_ICON',
    ' '  'ICON'       'X',
    'E'  'COLTEXT'    'Cancelled',
    'S'  'FIELDNAME'  'CANCELLED',
    'E'  'NO_OUT'     'X',
    'S'  'FIELDNAME'  'PASSFORM',
    'E'  'NO_OUT'     'X',
    'S'  'FIELDNAME'  'PASSBIRTH',
    'E'  'NO_OUT'     'X',
    'S'  'FIELDNAME'  'PHONE',
    ' '  'REF_FIELD'  'TELEPHONE',
    ' '  'REF_TABLE'  'SCUSTOM',
    ' '  'COL_POS'    4,
    'E'  'HOTSPOT'    'X',
    'S'  'FIELDNAME'  'SMOKER',
    'E'  'CHECKBOX'   'X',
    'S'  'FIELDNAME'  'INVOICE',
    'E'  'CHECKBOX'   'X',
    'S'  'FIELDNAME'  'CLASS',
    'E'  'EMPHASIZE'  'C510',
    'S'  'FIELDNAME'  'LOCCURAM',
    'E'  'COL_POS'    6,
    'S'  'FIELDNAME'  'DISPLAY_BOOKINGS',
    ' '  'COLTEXT'    'Display Detail',
    'E'  'COL_POS'    3
    .

    SET HANDLER lcl_event_handler=>on_double_click FOR go_alv.
    SET HANDLER lcl_event_handler=>on_hotspot_click FOR go_alv.
    SET HANDLER lcl_event_handler=>on_toolbar FOR go_alv.
    SET HANDLER lcl_event_handler=>on_user_command FOR go_alv.
    SET HANDLER lcl_event_handler=>on_button_click FOR go_alv.
    SET HANDLER lcl_event_handler=>on_before_user_command FOR go_alv.
    " 4. ALV Grid 안에 method 사용해서 data display
    CALL METHOD go_alv->set_table_for_first_display
      EXPORTING
*       i_buffer_active               =
*       i_bypassing_buffer            =
*       i_consistency_check           =
        i_structure_name              = 'SBOOK'
        is_variant                    = gs_variant
        i_save                        = 'A' "A, X, U, ''
        i_default                     = 'X'
        is_layout                     = gs_layout
*       is_print                      =
*       it_special_groups             =
        it_toolbar_excluding          = gt_uifunc
*       it_hyperlink                  =
*       it_alv_graphics               =
*       it_except_qinfo               =
*       ir_salv_adapter               =
      CHANGING
        it_outtab                     = gt_data
        it_sort                       = gt_sorter
        it_filter                     = gt_filter
        it_fieldcatalog               = gt_fcat
      EXCEPTIONS
        invalid_parameter_combination = 1
        program_error                 = 2
        too_many_lines                = 3
        OTHERS                        = 4.
    IF sy-subrc <> 0.
      MESSAGE 'Display 중에 오류' TYPE 'E'.
    ENDIF.

  ELSE.
    gs_stable-row = 'X'.
    gs_stable-col = 'X'.

    CALL METHOD go_alv->refresh_table_display
      EXPORTING
        is_stable      = gs_stable
        i_soft_refresh = '' " X : 정렬, 필터, 그외 기능들 유지
        " _(빈값) : 전체 리프레쉬
      EXCEPTIONS
        finished       = 1
        OTHERS         = 2.
    IF sy-subrc <> 0.
      MESSAGE 'Refresh 중에 오류' TYPE 'E'.
    ENDIF.
  ENDIF.

ENDMODULE.
*&---------------------------------------------------------------------*
*& Module CLEAR_OK_CODE OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE clear_ok_code OUTPUT.
  CLEAR ok_code.
ENDMODULE.
