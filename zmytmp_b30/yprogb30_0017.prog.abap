*&---------------------------------------------------------------------*
*& Report YPROGB30_0017
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT YPROGB30_0017.

PARAMETERS: pa_num TYPE I.

DATA: lv_num TYPE I.

WHILE lv_num < pa_num.
  PERFORM insert_record.
  lv_num = lv_num + 1.
ENDWHILE.
*&---------------------------------------------------------------------*
*& Form insert_record
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM insert_record .
  DATA: lv_idx TYPE NUMC10,
        ls_data TYPE ztscustom_b30.
  CALL FUNCTION 'NUMBER_GET_NEXT'
    EXPORTING
      nr_range_nr                   = '01'
      object                        = 'ZNO2_B30'
*     QUANTITY                      = '1'
*     SUBOBJECT                     = ' '
*     TOYEAR                        = '0000'
*     IGNORE_BUFFER                 = ' '
   IMPORTING
     NUMBER                        = lv_idx
*     QUANTITY                      =
*     RETURNCODE                    =
   EXCEPTIONS
     INTERVAL_NOT_FOUND            = 1
     NUMBER_RANGE_NOT_INTERN       = 2
     OBJECT_NOT_FOUND              = 3
     QUANTITY_IS_0                 = 4
     QUANTITY_IS_NOT_1             = 5
     INTERVAL_OVERFLOW             = 6
     BUFFER_OVERFLOW               = 7
     OTHERS                        = 8
            .
  IF sy-subrc <> 0.
    MESSAGE 'ERROR' TYPE 'E'.
    ELSE.
      ls_data-id = lv_idx.
      ls_data-name = '이건 NR 연습' && lv_idx.
      INSERT ztscustom_b30 FROM ls_data.
      IF sy-subrc = 0.
        WRITE:/ lv_idx , '완료'.
      ENDIF.
  ENDIF.

ENDFORM.
