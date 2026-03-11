*&---------------------------------------------------------------------*
*& Report ZPROGB30_0009
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZPROGB30_0009.

PARAMETERS: gv_num1 TYPE I,
            gv_op TYPE C LENGTH 1,
            gv_num2 TYPE I.

DATA: gv_result TYPE P DECIMALS 2           .

CASE gv_op.
  WHEN '+'.
    PERFORM getSum
      USING gv_num1 gv_num2 gv_result.
  WHEN '-'.
*    PERFORM getMinus
*      USING gv_num2.
*    PERFORM getSum
*      USING gv_num1 gv_num2 gv_result.
      PERFORM getsub(zprogb30_0009)
        USING gv_num1 gv_num2 gv_result.
  WHEN '*'.
    PERFORM getMul
      USING gv_num1 gv_num2 gv_result.
  WHEN '/'.
  PERFORM getDiv
    USING gv_num1 gv_num2 gv_result.
  WHEN '%'.
    DATA: gv_tmp1 TYPE BC400_ACT,
          gv_tmp2 TYPE BC400_MAX,
          gv_tmp3 TYPE BC400_PERC.
    gv_tmp1 = gv_num1.
    gv_tmp2 = gv_num2.
    CALL FUNCTION 'Z_BC400_B30_COMP_PERCENTAGE'
      EXPORTING
        iv_act                 = gv_tmp1
        iv_max                 = gv_tmp2
     IMPORTING
       EV_PERCENTAGE          = gv_tmp3
     EXCEPTIONS
       DIVISION_BY_ZERO       = 1
       OTHERS                 = 2
              .
    IF sy-subrc <> 0.
      MESSAGE '0으로 나누면 안돼용' TYPE 'E'.
    ENDIF.
    gv_result = gv_tmp3.

  WHEN OTHERS.
ENDCASE.

DATA gv_str TYPE string.
gv_str = gv_result.

IF gv_result < 0.
  PERFORM preminus
    CHANGING gv_str.

ENDIF.

WRITE: gv_str.

*&---------------------------------------------------------------------*
*& Form add
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> PA
*&      --> PB
*&---------------------------------------------------------------------*
FORM getSum  USING    p_pa
                   p_pb
            CHANGING p_result.
  p_result = p_pa + p_pb.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form getSub
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> GV_NUM1
*&      --> GV_NUM2
*&      --> GV_RESULT
*&---------------------------------------------------------------------*
FORM getSub  USING    p_gv_num1
                      p_gv_num2
                      p_gv_result.
  p_gv_result = p_gv_num1 - p_gv_num2.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form getDiv
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> GV_NUM1
*&      --> GV_NUM2
*&      --> GV_RESULT
*&---------------------------------------------------------------------*
FORM getDiv  USING    p_gv_num1
                      p_gv_num2
                      p_gv_result.
  IF p_gv_num2 = 0.
    MESSAGE '0으로 나누면 안돼!!' TYPE 'E'.
  ELSE.
    p_gv_result = p_gv_num1 DIV p_gv_num2.
  ENDIF.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form getMul
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> GV_NUM1
*&      --> GV_NUM2
*&      --> GV_RESULT
*&---------------------------------------------------------------------*
FORM getMul  USING    p_gv_num1
                      p_gv_num2
                      p_gv_result.
  p_gv_result = p_gv_num1 * p_gv_num2.
ENDFORM.

FORM getMinus CHANGING p_result.
  p_result = - p_result.
ENDFORM.

FORM preMinus CHANGING VALUE(p_gv_str).
  DATA lv_length TYPE I.
  lv_length = STRLEN( p_gv_str ).
  p_gv_str = substring( val = p_gv_str off = 0 len = lv_length - 1 ).

  CONCATENATE '-' p_gv_str INTO p_gv_str.
ENDFORM.
