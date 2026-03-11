*&---------------------------------------------------------------------*
*& Include          YPROGB30_0009_F01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Form get_data
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM get_data .
  SELECT  *
    FROM sflight
    INTO CORRESPONDING FIELDS OF TABLE gt_flight
    WHERE carrid IN so_car
      AND connid IN so_con.

    LOOP AT gt_flight INTO gs_flight.
*      gs_flight-percentage = gs_flight-seatsocc / gs_flight-seatsmax * 100.
      IF gs_flight-seatsocc = 0.
        gs_flight-excp_fld = '1'.
      ELSEIF gs_flight-seatsocc < 50.
        gs_flight-excp_fld = '2'.
      ELSE.
        gs_flight-excp_fld = '3'.
      ENDIF.

      IF sy-datum(6) = gs_flight-fldate(6).
        gs_flight-col_fld = 'C' && col_positive && '01'.
      ENDIF.

      IF gs_flight-planetype = '747-400'.
        ls_scol-fname = 'PLANETYPE'.
        ls_scol-color-col = '5'.
        ls_scol-color-int = '1'.
        ls_scol-color-inv = '0'.
        APPEND ls_scol TO gs_flight-lt_scol.
        CLEAR ls_scol.
      ENDIF.

      IF gs_flight-fldate < sy-datum.
        gs_flight-changes_possible = icon_space.
      ELSE.
        gs_flight-changes_possible = icon_okay.
      ENDIF.

      MODIFY gt_flight FROM gs_flight.
    ENDLOOP.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form set_layout
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_layout .
  gs_layout-grid_title = TEXT-h01.
  gs_layout-zebra = 'X'.
  gs_layout-cwidth_opt = 'X'.
  gs_layout-sel_mode = 'C'.
  gs_layout-no_hgridln = 'X'.
  gs_layout-no_vgridln = 'X'.

  gs_layout-excp_fname = 'EXCP_FLD'.
  gs_layout-excp_led = 'X'.

  gs_layout-info_fname = 'COL_FLD'.
  gs_layout-ctab_fname = 'LT_SCOL'.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form set_fieldcat
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_fieldcat .
  CLEAR gs_fcat.
  gs_fcat-fieldname = 'SEATSOCC'.
  gs_fcat-do_sum = 'X'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'PAYMENTSUM'.
  gs_fcat-no_out = 'X'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'EXCP_FLD'.
  gs_fcat-coltext = 'Utilization'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'CHANGES_POSSIBLE'.
  gs_fcat-col_pos = 5.
  gs_fcat-coltext = 'Changes Possible'.
  gs_fcat-tooltip = 'Are changes possible?'.
  APPEND gs_fcat TO gt_fcat.
ENDFORM.
