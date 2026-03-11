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
      gs_flight-percentage = gs_flight-seatsocc / gs_flight-seatsmax * 100.
      IF gs_flight-seatsocc < 50.
        gs_flight-excp_fld = '1'.
      ELSEIF gs_flight-seatsocc < 200.
        gs_flight-excp_fld = '2'.
      ELSE.
        gs_flight-excp_fld = '3'.
      ENDIF.

      IF sy-datum(4) = gs_flight-fldate(4).
        gs_flight-col_fld = 'C' && col_positive && '11'.
      ENDIF.

      IF gs_flight-seatsmax - gs_flight-seatsocc < 10.
        ls_scol-fname = 'SEATSMAX'.
        ls_scol-color-col = '6'.
        ls_scol-color-int = '0'.
        ls_scol-color-inv = '1'.
        APPEND ls_scol TO gs_flight-lt_scol.
        CLEAR ls_scol.

        ls_scol-fname = 'SEATSOCC'.
        ls_scol-color-col = '6'.
        ls_scol-color-int = '0'. " 1이 진하게 0이 연하게
        ls_scol-color-inv = '1'. "1이 글자, 0이 배경 - 1진하게 1글자는 불가능하다. 11은 불가능
        APPEND ls_scol TO gs_flight-lt_scol.
        CLEAR ls_scol.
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
  gs_layout-grid_title = 'Flight List'.
  gs_layout-zebra = 'X'.
  gs_layout-cwidth_opt = 'X'.
  gs_layout-sel_mode = 'C'.

  gs_layout-excp_fname = 'EXCP_FLD'.
  gs_layout-excp_led = 'X'.

  gs_layout-info_fname = 'COL_FLD'.
  gs_layout-ctab_fname = 'LT_SCOL'.
ENDFORM.
