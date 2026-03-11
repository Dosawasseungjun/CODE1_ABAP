*&---------------------------------------------------------------------*
*& Include          ZCUSCLASS_B30_O01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Module STATUS_0100 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE status_0100 OUTPUT.
  SET PF-STATUS 'S100'.
  SET TITLEBAR 'T100'.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module INIT_ALV OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE init_alv OUTPUT.
  IF go_cont IS INITIAL.
    CREATE OBJECT go_cont
      EXPORTING
        container_name              = 'CUS_AREA'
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
      MESSAGE 'ALV Grid 생성 중 오류' TYPE 'E'.
    ENDIF.

    PERFORM set_layout USING:
          'GRID_TITLE' '고객 리스트',
          'CWIDTH_OPT' 'X',
          'SEL_MODE' 'X',
          'INFO_FNAME' 'COL_FLD',
          'CTAB_FNAME' 'LT_SCOL',
          'STYLEFNAME' 'IT_CELL_STYLE'.

    PERFORM set_fieldcat USING:
    'S'  'FIELDNAME'  'BUSPARTNUM',
    'E'  'COLTEXT'    '고객번호',
    'S'  'FIELDNAME'  'NAME',
    'E'  'COLTEXT'     '이름',
    'S'  'FIELDNAME'  'DOMAINTEXT',
    'E'  'COLTEXT'     '고객 분류',
    'S'  'FIELDNAME'  'CUSTCLASSNAME',
    'E'  'COLTEXT'     '고객 등급',
    'S'  'FIELDNAME'  'BUSPATYP',
    'E'  'COLTEXT'     'BUSATYPE',
    'S'  'FIELDNAME'  'DISCOUNT',
    'E'  'COLTEXT'     '할인률'
    .

    CALL METHOD go_alv->set_table_for_first_display
      EXPORTING
        is_layout                     = gs_layout
      CHANGING
        it_outtab                     = gt_data
        it_fieldcatalog               = gt_fcat
      EXCEPTIONS
        invalid_parameter_combination = 1
        program_error                 = 2
        too_many_lines                = 3
        OTHERS                        = 4.
    IF sy-subrc <> 0.
      MESSAGE 'Display 중 오류!' TYPE 'E'.
    ENDIF.
  ELSE.
    DATA: ls_stable TYPE lvc_s_stbl.

    ls_stable-row = 'X'.
    ls_stable-col = 'X'.
    CALL METHOD go_alv->refresh_table_display
      EXPORTING
        is_stable = ls_stable
      EXCEPTIONS
        finished  = 1
        OTHERS    = 2.
    IF sy-subrc <> 0.
      MESSAGE 'Refresh 중에 오류!' TYPE 'E'.
    ENDIF.
  ENDIF.
ENDMODULE.
