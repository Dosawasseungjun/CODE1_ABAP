*&---------------------------------------------------------------------*
*& Include          ZPROGB30_0028_O01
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
*& Module CLEAR_OK_CODE OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE clear_ok_code OUTPUT.
CLEAR ok_code.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module INIT_ALV OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE init_alv OUTPUT.
  IF go_cont IS INITIAL.
    " 1. Screen에 Custom Area 추가
    " 2. Container Control 생성 (Area와 연결)
    CREATE OBJECT go_cont
      EXPORTING
        container_name              = 'AREA'
      EXCEPTIONS
        cntl_error                  = 1
        cntl_system_error           = 2
        create_error                = 3
        lifetime_error              = 4
        lifetime_dynpro_dynpro_link = 5
        others                      = 6
        .
    IF sy-subrc <> 0.
     MESSAGE 'Container 생성 중 오류 발생!!' TYPE 'E'.
    ENDIF.

    " 3. ALV Grid 생성
    CREATE OBJECT go_alv
      EXPORTING
        i_parent          = go_cont
      EXCEPTIONS
        error_cntl_create = 1
        error_cntl_init   = 2
        error_cntl_link   = 3
        error_dp_create   = 4
        others            = 5
        .
    IF sy-subrc <> 0.
     MESSAGE 'ALV Grid 생성 중 오류 밠맹!!' TYPE 'E'.
    ENDIF.

    CALL METHOD go_alv->set_table_for_first_display
        EXPORTING
          i_structure_name              = 'SFLIGHT'
        CHANGING
          it_outtab                     = gt_flight
*          it_fieldcatalog               =
*          it_sort                       =
*          it_filter                     =
        EXCEPTIONS
          invalid_parameter_combination = 1
          program_error                 = 2
          too_many_lines                = 3
          others                        = 4
              .
      IF sy-subrc <> 0.
        MESSAGE 'Display 중 오류 발생!!' TYPE 'E'.
      ENDIF.

      ELSE.
        CALL METHOD go_alv->refresh_table_display
        EXCEPTIONS
          finished       = 1
          others         = 2
              .
      IF sy-subrc <> 0.
        MESSAGE 'Refresh 중 오류 발생 !!' TYPE 'E'.
      ENDIF.
  ENDIF.

ENDMODULE.
