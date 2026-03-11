*&---------------------------------------------------------------------*
*& Report ZPROGB30_0035
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZPROGB30_0035.

"Number get INfo
*CALL FUNCTION 'NUMBER_GET_INFO'
*  EXPORTING
*   NR_RANGE_NR              = 'A1'
*    object                   = znum_b30
*   SUBOBJECT                = ' '
*   TOYEAR                   = '0000'
* IMPORTING
*   INTERVAL                 =
*   NRIV                     =
* EXCEPTIONS
*   INTERVAL_NOT_FOUND       = 1
*   OBJECT_NOT_FOUND         = 2
*   OTHERS                   = 3
*          .
*IF sy-subrc <> 0.
* Implement suitable error handling here
*ENDIF.

" 다음 번호를 채번해서 번호를 취득할 수 있음
DATA: lv_number TYPE NUMC10.

CALL FUNCTION 'NUMBER_GET_NEXT'
  EXPORTING
    nr_range_nr                   = 'A1'
    object                        = 'ZNUM_B30'
*   QUANTITY                      = '1'
*   SUBOBJECT                     = ' '
*   TOYEAR                        = '0000'
*   IGNORE_BUFFER                 = ' '
 IMPORTING
   NUMBER                        =  lv_number
*   QUANTITY                      =
*   RETURNCODE                    =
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
IF sy-subrc = 0.
  WRITE: lv_number.
  ELSE.
    EXIT.
ENDIF.


"  Number Check return code가 빈값이면  사용가능 'X' 면 사용 불가능
*CALL FUNCTION 'NUMBER_CHECK'
*  EXPORTING
*    nr_range_nr                   =
*    number                        =
*    OBJECT                        =
**   SUBOBJECT                     = ' '
**   TOYEAR                        = '0000'
**   NUMERIC_CHECK                 = ' '
**   LENGTH_CHECK                  =
** IMPORTING
**   RETURNCODE                    =
** EXCEPTIONS
**   INTERVAL_NOT_FOUND            = 1
**   NUMBER_RANGE_NOT_EXTERN       = 2
**   OBJECT_NOT_FOUND              = 3
**   OTHERS                        = 4
*          .
*IF sy-subrc <> 0.
** Implement suitable error handling here
*ENDIF.
