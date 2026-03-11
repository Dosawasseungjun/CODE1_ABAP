*&---------------------------------------------------------------------*
*& Report ZBC400_30_SUBROUTINE
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZBC400_30_SUBROUTINE.

TYPES tv_percent TYPE P LENGTH 16 DECIMALS 2.

PARAMETERS: pa_int1 TYPE tv_percent,
            pa_int2 TYPE tv_percent,
            pa_char TYPE C.

DATA: gv_result TYPE tv_percent,
      gv_str TYPE string.

IF pa_int2 = 0.
    MESSAGE '0으로 나눌 수 없습니다.' TYPE 'W'.
ELSE.
  gv_result = pa_int1 / pa_int2.
  gv_str = gv_result.
  IF pa_char = '%'.
    PERFORM getpercent(zbc400_30_subroutine)
    USING pa_int1 pa_int2
    CHANGING gv_result gv_str.

    CONCATENATE gv_str '%' INTO gv_str.
  ENDIF.

  WRITE: 0(5) pa_int1, 6(2) '/', 8(5) pa_int2, 13(2) '=', 16(10) gv_str.
ENDIF.



FORM getPercent
  USING VALUE(pv_act) VALUE(pv_max)
  CHANGING cv_result cv_str.

  cv_result = pv_act / pv_max * 100.
  cv_str = cv_result.
ENDFORM.
