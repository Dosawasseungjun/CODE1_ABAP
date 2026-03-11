*&---------------------------------------------------------------------*
*& Include          MZMDPB30_003_F01
*&---------------------------------------------------------------------*


FORM my_query.
  SELECT SINGLE *
    INTO CORRESPONDING FIELDS OF zscarrflight_b30
    FROM scarr AS a INNER JOIN sflight AS b ON a~carrid = b~carrid
    WHERE a~carrid = zscarrflight_b30-carrid AND b~connid = zscarrflight_b30-connid AND b~fldate = zscarrflight_b30-fldate.

  IF sy-subrc <> 0.
    MESSAGE '해당하는 데이터를 찾을 수 없습니다.' TYPE 'I'.
    CLEAR zscarrflight_b30.
  ENDIF.
ENDFORM.
