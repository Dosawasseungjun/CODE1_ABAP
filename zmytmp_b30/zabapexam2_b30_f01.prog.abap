*&---------------------------------------------------------------------*
*& Include          ZABAPEXAM2_B30_F01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Form set_layout
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_layout .
  gs_layout-grid_title = '예약현황'.
  gs_layout-zebra = 'X'.
  gs_layout-cwidth_opt = 'X'.
  gs_layout-sel_mode = 'A'.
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
  gs_fcat-fieldname = 'BOOKID'.
  gs_fcat-ref_field = 'BOOKID'.
  gs_fcat-ref_table = 'SBOOK'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'CUSTOMID'.
  gs_fcat-ref_field = 'CUSTOMID'.
  gs_fcat-ref_table = 'SBOOK'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'NAME'.
  gs_fcat-ref_field = 'NAME'.
  gs_fcat-ref_table = 'SCUSTOM'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'STATUS'.
  gs_fcat-ref_field = 'STATUS'.
  gs_fcat-ref_table = 'ZTMENU_B30'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'STATUS_TEXT'.
  gs_fcat-coltext = 'Status Text'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'REQDATE'.
  gs_fcat-ref_field = 'REQDATE'.
  gs_fcat-ref_table = 'ZTMENU_B30'.
  gs_fcat-coltext = 'Request Date'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'CUSTTYPE'.
  gs_fcat-ref_field = 'CUSTTYPE'.
  gs_fcat-ref_table = 'SBOOK'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'CLASS'.
  gs_fcat-ref_field = 'CLASS'.
  gs_fcat-ref_table = 'SBOOK'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'FLDATE'.
  gs_fcat-ref_field = 'FLDATE'.
  gs_fcat-ref_table = 'SBOOK'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'CONNID'.
  gs_fcat-ref_field = 'CONNID'.
  gs_fcat-ref_table = 'SBOOK'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'CARRID'.
  gs_fcat-ref_field = 'CARRID'.
  gs_fcat-ref_table = 'SBOOK'.
  APPEND gs_fcat TO gt_fcat.

  CLEAR gs_fcat.
  gs_fcat-fieldname = 'CARRNAME'.
  gs_fcat-ref_field = 'CARRNAME'.
  gs_fcat-ref_table = 'SCARR'.
  APPEND gs_fcat TO gt_fcat.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form refresh_alv
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> GO_ALV
*&---------------------------------------------------------------------*
FORM refresh_alv  USING    p_alv TYPE REF TO cl_gui_alv_grid.
  CALL METHOD p_alv->refresh_table_display
    EXCEPTIONS
      finished       = 1
      others         = 2
          .
  IF sy-subrc <> 0.
    MESSAGE 'Refresh 중 오류!' TYPE 'E'.
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form get_menu_data
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM get_menu_data .
  DATA: lt_domain_values TYPE TABLE OF DD07V,
        ls_domain_values LIKE LINE OF lt_domain_values.
  CALL FUNCTION 'GET_DOMAIN_VALUES'
    EXPORTING
      domname               = 'ZDOMENUSTAT_B30'
   TABLES
     VALUES_TAB            = lt_domain_values
   EXCEPTIONS
     NO_VALUES_FOUND       = 1
     OTHERS                = 2
            .
  IF sy-subrc <> 0.
    MESSAGE 'domain value 가져오는 중 오류!' TYPE 'E'.
  ENDIF.

  SELECT *
    INTO CORRESPONDING FIELDS OF TABLE gt_menu
    FROM ztmenu_b30
    WHERE carrid = pa_car
      AND connid IN so_con
      AND fldate IN so_fdt.

    SORT gt_menu BY reqdate DESCENDING.

  LOOP AT gt_data INTO gs_data.
    READ TABLE gt_menu INTO gs_menu WITH KEY bookid = gs_data-bookid.

    IF sy-subrc = 0.
      gs_data-status = gs_menu-status.
      IF gs_menu-reqdate = sy-datum.
        gs_data-reqdate = gs_menu-reqdate.
      ENDIF.
    ELSE.
      gs_data-status = 'A'.
    ENDIF.

    LOOP AT lt_domain_values INTO ls_domain_values.
       IF gs_data-status = ls_domain_values-domvalue_l.
         gs_data-status_text = ls_domain_values-ddtext.
       ENDIF.
     ENDLOOP.

    MODIFY gt_data FROM gs_data.
  ENDLOOP.

  SORT gt_data BY reqdate DESCENDING bookid ASCENDING.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form get_menu_alv_data
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM get_menu_alv_data .
  SELECT *
    INTO TABLE gt_menu_alv
    FROM smenu
    WHERE carrid = pa_car.

  DATA: lv_carrname TYPE scarr-carrname,
        lt_smealt TYPE TABLE OF smealt,
        ls_smealt LIKE LINE OF lt_smealt.

   SELECT SINGLE carrname INTO lv_carrname
     FROM scarr
     WHERE carrid = pa_car.

   SELECT * INTO TABLE lt_smealt FROM smealt WHERE sprache = sy-langu AND carrid = pa_car.

   LOOP AT gt_menu_alv INTO gs_menu_alv.
     "에피타이저
     READ TABLE lt_smealt INTO ls_smealt WITH KEY mealnumber = gs_menu_alv-starter.
     IF sy-subrc = 0.
       gs_menu_alv-appe_txt = ls_smealt-text.
     ENDIF.

     " 메인메뉴
     READ TABLE lt_smealt INTO ls_smealt WITH KEY mealnumber = gs_menu_alv-maincourse.
     IF sy-subrc = 0.
       gs_menu_alv-main_txt = ls_smealt-text.
     ENDIF.

     " 디저트
     READ TABLE lt_smealt INTO ls_smealt WITH KEY mealnumber = gs_menu_alv-dessert.
     IF sy-subrc = 0.
       gs_menu_alv-dsrt_txt = ls_smealt-text.
     ENDIF.

    gs_menu_alv-carrname = lv_carrname.
     "갱신
    MODIFY gt_menu_alv FROM gs_menu_alv.
   ENDLOOP.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form set_layout_doc
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_layout_doc .
  gs_layout_doc-grid_title = 'Select Flight Menu'.
  gs_layout_doc-zebra = 'X'.
  gs_layout_doc-cwidth_opt = 'A'.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form set_fieldcat_doc
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_fieldcat_doc .
  CLEAR gs_fcat_doc.
  gs_fcat_doc-fieldname = 'CARRID'.
  gs_fcat_doc-ref_table = 'SMENU'.
  gs_fcat_doc-ref_field = 'CARRID'.
  APPEND gs_fcat_doc TO gt_fcat_doc.

  CLEAR gs_fcat_doc.
  gs_fcat_doc-fieldname = 'CARRNAME'.
  gs_fcat_doc-ref_table = 'SCARR'.
  gs_fcat_doc-ref_field = 'CARRNAME'.
  APPEND gs_fcat_doc TO gt_fcat_doc.

  CLEAR gs_fcat_doc.
  gs_fcat_doc-fieldname = 'MENUNUMBER'.
  gs_fcat_doc-ref_table = 'SMENU'.
  gs_fcat_doc-ref_field = 'MENUNUMBER'.
  APPEND gs_fcat_doc TO gt_fcat_doc.

  CLEAR gs_fcat_doc.
  gs_fcat_doc-fieldname = 'STARTER'.
  gs_fcat_doc-ref_table = 'SMENU'.
  gs_fcat_doc-ref_field = 'STARTER'.
  APPEND gs_fcat_doc TO gt_fcat_doc.

  CLEAR gs_fcat_doc.
  gs_fcat_doc-fieldname = 'APPE_TXT'.
  gs_fcat_doc-ref_table = 'SMEALT'.
  gs_fcat_doc-ref_field = 'TEXT'.
  APPEND gs_fcat_doc TO gt_fcat_doc.

  CLEAR gs_fcat_doc.
  gs_fcat_doc-fieldname = 'MAINCOURSE'.
  gs_fcat_doc-ref_table = 'SMENU'.
  gs_fcat_doc-ref_field = 'MAINCOURSE'.
  APPEND gs_fcat_doc TO gt_fcat_doc.

  CLEAR gs_fcat_doc.
  gs_fcat_doc-fieldname = 'MAIN_TXT'.
  gs_fcat_doc-ref_table = 'SMEALT'.
  gs_fcat_doc-ref_field = 'TEXT'.
  APPEND gs_fcat_doc TO gt_fcat_doc.

  CLEAR gs_fcat_doc.
  gs_fcat_doc-fieldname = 'DESSERT'.
  gs_fcat_doc-ref_table = 'SMENU'.
  gs_fcat_doc-ref_field = 'DESSERT'.
  APPEND gs_fcat_doc TO gt_fcat_doc.

  CLEAR gs_fcat_doc.
  gs_fcat_doc-fieldname = 'DSRT_TXT'.
  gs_fcat_doc-ref_table = 'SMEALT'.
  gs_fcat_doc-ref_field = 'TEXT'.
  APPEND gs_fcat_doc TO gt_fcat_doc.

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
SELECT b~bookid b~customid b~custtype b~class b~fldate b~connid b~carrid a~name  c~carrname
    FROM scustom AS a INNER JOIN
         sbook AS b ON a~id = b~customid
         INNER JOIN scarr AS c ON b~carrid = c~carrid
    INTO CORRESPONDING FIELDS OF TABLE gt_data
    WHERE b~carrid = pa_car
      AND b~connid IN so_con
      AND b~fldate IN so_fdt
      AND b~cancelled <> 'X'
    .

   IF sy-subrc <> 0.
     MESSAGE '예약 내역이 존재하지 않습니다' TYPE 'E'.
   ENDIF.
ENDFORM.
