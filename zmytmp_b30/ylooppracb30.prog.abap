*&---------------------------------------------------------------------*
*& Report YLOOPPRACB30
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ylooppracb30.

*PARAMETERS: pv_idx1 TYPE I,
*            pv_idx2 TYPE I.
*
*IF pv_idx1 > pv_idx2.
*  DATA tmp TYPE I.
*  tmp = pv_idx1.
*  pv_idx1 = pv_idx2.
*  pv_idx2 = tmp.
*ENDIF.
*
*DO.
*  IF sy-index > pv_idx2.
*    EXIT.
*  ELSEIF sy-index >= pv_idx1 AND sy-index MOD 2 = 1.
*    WRITE: / sy-index.
*  ENDIF.
*ENDDO.

**********************************************************************

PARAMETERS: pa_small TYPE i,
            pa_big   TYPE i.

CONSTANTS: gc_num TYPE i VALUE 3.

IF pa_small IS INITIAL OR pa_big IS INITIAL.
  MESSAGE '숫자를 입력해주세요'(er1) TYPE 'E'.
ELSEIF pa_small > pa_big.
  MESSAGE '앞이 더 작은 숫자여야합니다.'(er2) TYPE 'E'.
ELSE.
  DO.
    IF sy-index > pa_big.
      EXIT.
    ELSEIF sy-index BETWEEN pa_small AND pa_big AND sy-index MOD gc_num = 0.
      WRITE: / sy-index.
    ENDIF.
  ENDDO.
ENDIF.
