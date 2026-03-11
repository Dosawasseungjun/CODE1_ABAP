*&---------------------------------------------------------------------*
*& Report YPROGB30_0024
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT YPROGB30_0024.

PARAMETERS: pa_file TYPE localfile.

DATA: gt_filename TYPE filetable,
      gv_rc TYPE I.
DATA: gt_excel_data TYPE TABLE OF alsmex_tabline.

TYPES BEGIN OF ts_data.
  TYPES: id(10),
         name(20),
         age(10),
         address(20).
TYPES END OF ts_data.
DATA: gt_itab TYPE TABLE OF ts_data,
      gs_itab TYPE ts_data.

FIELD-SYMBOLS: <fs>.

"파일업로드 대상 파일들의 확장자 필터
CONSTANTS: gc_filters TYPE string VALUE
'EXCEL FILES (*.XLSX)|*.XLSX|EXCEL FILES (*.XLS)|*.XLS|'.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR pa_file.
  cl_gui_frontend_services=>file_open_dialog(
    EXPORTING
      window_title            = '파일찾기'                 " Title Of File Open
      default_filename        = space                 " Default File Name
      file_filter             = gc_filters                 " File Extension Filter String
      initial_directory       = 'C:'                 " Initial Directory
    CHANGING
      file_table              = gt_filename                 " Table Holding Selected Files
      rc                      = gv_rc                 " Return Code : 받아오는 파일의 개수
    EXCEPTIONS
      file_open_dialog_failed = 1                " "Open File" dialog failed
      cntl_error              = 2                " Control error
      error_no_gui            = 3                " No GUI available
      not_supported_by_gui    = 4                " GUI does not support this
      others                  = 5
  ).
  IF SY-SUBRC = 0.
    "업로드한 파일 중 INDEX 1 에 해당되는 건을 pa_file 에 할당
    READ TABLE gt_filename INTO pa_file INDEX 1.
  ENDIF.

START-OF-SELECTION.
  IF pa_file IS NOT INITIAL.
    CALL FUNCTION 'ALSM_EXCEL_TO_INTERNAL_TABLE'
      EXPORTING
        filename                      = pa_file
        i_begin_col                   = 2 "엑셀에서 추출 시작할 Column
        i_begin_row                   = 5 "엑셀에서 추출 시작할 Row
        i_end_col                     = 5 "엑셀에서 추출 끝낼 Column
        i_end_row                     = 100 "엑셀에서 추출 끝낼 Row (2~100행)
      TABLES
        intern                        = gt_excel_data
      EXCEPTIONS
        INCONSISTENT_PARAMETERS       = 1
        UPLOAD_OLE                    = 2
        OTHERS                        = 3
              .
    IF gt_excel_data IS NOT INITIAL.
      SORT gt_excel_data BY row col.
      LOOP AT gt_excel_data INTO DATA(gs_excel_data).

* 필드심볼 이용
        UNASSIGN <fs>. "CLEAR와 비슷하게 필드심볼 재사용 시 연결 해제
        ASSIGN COMPONENT gs_excel_data-col OF STRUCTURE gs_itab TO <fs>.
        <fs> = gs_excel_data-value.

        AT END OF row. "row 값이 변경되기 전 마지막에 반영
          APPEND gs_itab TO gt_itab.
          CLEAR gs_itab.
        ENDAT.
      ENDLOOP.
      cl_demo_output=>display( gt_itab ).
      WRITE: gv_rc.
    ENDIF.
  ENDIF.
