*&---------------------------------------------------------------------*
*& Report ZBC400_30_COMPUTE
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zbc400_30_compute.

PARAMETERS: pa_int1 TYPE Int8,
            pa_op   TYPE c,
            pa_int2 TYPE Int8.


DATA gv_result TYPE P DECIMALS 2.

CASE pa_op.
  WHEN '+'.
    gv_result = pa_int1 + pa_int2.
  WHEN '-'.
    gv_result = pa_int1 - pa_int2.
  WHEN '*'.
    gv_result = pa_int1 * pa_int2.
  WHEN '/'.
    IF pa_int2 = 0.
      MESSAGE ''(dbz) TYPE 'E'.
    ELSE.
      gv_result = pa_int1 / pa_int2.
    ENDIF.
  WHEN '%'.
    IF pa_int2 = 0.
      MESSAGE ''(dbz) TYPE 'E'.
    ELSE.
      gv_result = pa_int1 MOD pa_int2.
    ENDIF.
  WHEN '^'.
    gv_result = pa_int1 ** pa_int2.
  WHEN OTHERS.
    MESSAGE '해당 기호는 지원하지 않습니다.'(er1) TYPE 'E'.
ENDCASE.

WRITE: '결과 : ', gv_result. "  USING EDIT MASK '==SD'.
