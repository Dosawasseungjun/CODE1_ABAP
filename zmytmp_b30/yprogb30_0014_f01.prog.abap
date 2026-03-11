*&---------------------------------------------------------------------*
*& Include          YPROGB30_0013_F01
*&---------------------------------------------------------------------*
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
  gs_fcat-fieldname = 'SEATSREM'.
  gs_fcat-coltext = 'Seats Remain'.
  gs_fcat-col_pos = 12.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'MY_CLASS'.
  gs_fcat-ref_table = 'SBOOK'.
  gs_fcat-ref_field = 'CLASS'.
  gs_fcat-col_pos = 4.
  gs_fcat-hotspot = 'X'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'PRICE'.
  gs_fcat-do_sum = 'X'.
  APPEND gs_fcat TO gt_fcat.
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
  gs_layout-grid_title = '나의 ALV'.
  gs_layout-zebra = 'X'.
  gs_layout-col_opt = 'X'.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form get_data
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM get_data .
  DATA: BEGIN OF ls_data,
    carrid TYPE scarr-carrid,
    carrname TYPE scarr-carrname,
    currcode TYPE scarr-currcode,
    END OF ls_data,
    lt_data LIKE TABLE OF ls_data.

  DATA: BEGIN OF ls_data2,
    carrid TYPE sbook-carrid,
    connid TYPE sbook-connid,
    fldate TYPE sbook-fldate,
    bookid TYPE sbook-bookid,
    class TYPE sbook-class,
    END OF ls_data2.
  DATA lt_data2 LIKE TABLE OF ls_data2.

  SELECT *
    FROM sflight
    INTO CORRESPONDING FIELDS OF TABLE gt_data
    WHERE carrid IN so_car
      AND connid IN so_con
      AND fldate IN so_fdt.


  IF sy-subrc <> 0.
    MESSAGE '데이터 없어요~' TYPE 'E'.
  ELSE.
    SORT gt_data BY carrid connid fldate.
    SELECT carrid carrname currcode
      FROM scarr
      INTO TABLE lt_data
      FOR ALL ENTRIES IN gt_data
      WHERE carrid = gt_data-carrid.

    SELECT *
      FROM sbook
      INTO CORRESPONDING FIELDS OF TABLE lt_data2
      FOR ALL ENTRIES IN gt_data
      WHERE carrid = gt_data-carrid
        AND connid = gt_data-connid
        AND fldate = gt_data-fldate
      ORDER BY PRIMARY KEY.

*    SORT lt_data2 BY bookid.

    LOOP AT gt_data INTO gs_data.
      READ TABLE lt_data INTO ls_data WITH KEY carrid = gs_data-carrid.
      IF sy-subrc = 0.
        gs_data-carrname = ls_data-carrname.
        gs_data-currcode = ls_data-currcode.
      ENDIF.


      READ TABLE lt_data2 INTO ls_data2 WITH KEY carrid = gs_data-carrid connid = gs_data-connid fldate = gs_data-fldate.

      gs_data-seatsrem = gs_data-seatsmax - gs_data-seatsocc.
      gs_data-bookid = ls_data2-bookid.
      gs_data-my_class = ls_data2-class.

      MODIFY gt_data FROM gs_data.
      CLEAR: gs_data, ls_data.
    ENDLOOP.
  ENDIF.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form set_sorter
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_sorter .
  IF gt_sorter IS INITIAL.
    gs_sorter-fieldname = 'MY_CLASS'.
    gs_sorter-spos = 1.
    gs_sorter-up = 'X'.
    gs_sorter-subtot = 'X'.
    APPEND gs_sorter TO gt_sorter.
    CLEAR gs_sorter.
  ENDIF.
ENDFORM.
