*&---------------------------------------------------------------------*
*& Include          ZCUSCLASS_B30_F01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Form set_layout
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> P_
*&      --> P_
*&---------------------------------------------------------------------*
FORM set_layout USING pv_fname TYPE any
                      pv_value TYPE any. " default layout이 있으면 그게 우선순위라 적용이 안되는듯?
  gs_layout-(pv_fname)  = pv_value.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form set_fieldcat
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> P_
*&      --> P_
*&      --> P_
*&---------------------------------------------------------------------*
FORM set_fieldcat USING pv_type TYPE c
                        pv_fname TYPE any
                        pv_value TYPE any.

  FIELD-SYMBOLS <fs> TYPE any.

  IF pv_type = 'S'. "Start
    CLEAR gs_fcat.
  ENDIF.

  gs_fcat-(pv_fname) = pv_value.

  IF pv_type = 'E'. "End
    APPEND gs_fcat TO gt_fcat.
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form customize_data
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM customize_data .
  LOOP AT gt_data ASSIGNING FIELD-SYMBOL(<fs_data>).
    IF <fs_data>-custtype = 'B'.
      <fs_data>-col_fld = 'C500'.
    ENDIF.

    IF <fs_data>-cusclass = 'VP'.
      ls_scol-fname = 'CUSTCLASSNAME'.
      ls_scol-color-col = '3'.
      ls_scol-color-int = '1'.
      ls_scol-color-inv = '0'.

      APPEND ls_scol TO <fs_data>-lt_scol.
      CLEAR ls_scol.
    ELSEIF <fs_data>-cusclass = 'B'.
      ls_scol-fname = 'CUSTCLASSNAME'.
      ls_scol-color-col = '1'.
      ls_scol-color-int = '1'.
      ls_scol-color-inv = '0'.

      APPEND ls_scol TO <fs_data>-lt_scol.
      CLEAR ls_scol.
    ELSEIF <fs_data>-cusclass = 'VB'.
      ls_scol-fname = 'CUSTCLASSNAME'.
      ls_scol-color-col = '5'.
      ls_scol-color-int = '1'.
      ls_scol-color-inv = '0'.

      APPEND ls_scol TO <fs_data>-lt_scol.
      CLEAR ls_scol.
    ENDIF.

  ENDLOOP.
ENDFORM.
