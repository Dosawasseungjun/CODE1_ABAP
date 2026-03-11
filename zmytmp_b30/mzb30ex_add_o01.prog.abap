*&---------------------------------------------------------------------*
*& Include          MZB30EX_O01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Module STATUS_0100 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE status_0100 OUTPUT.
  SET PF-STATUS 'S100'.
  SET TITLEBAR 'T100'.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module CLEAR_OK_CODE OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE clear_ok_code OUTPUT.
  CLEAR ok_code.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module SET_TABSTRIP OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE set_tabstrip OUTPUT.
  CASE my_tabstrip-activetab.
    WHEN 'TAB01'.
      gv_dynnr = '0110'.
    WHEN 'TAB02'.
      gv_dynnr = '0120'.
    WHEN 'TAB03'.
      gv_dynnr = '0130'.
    WHEN OTHERS.
      gv_dynnr = '0110'.
      my_tabstrip-activetab = 'TAB01'.

  ENDCASE.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module SET_FIRST_SCREEN OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE set_first_screen OUTPUT.
  SELECT SINGLE *
    INTO CORRESPONDING FIELDS OF zstrsflightb04
    FROM sflight
    WHERE carrid = zallflightb30-carrid
      AND connid = zallflightb30-connid
      AND fldate = zallflightb30-fldate.

  IF sy-subrc <> 0.
    CLEAR zstrsflightb04.
    MESSAGE 'carrid, connid, fldate를 입력해주세용~' TYPE 'I'.
  ELSE.
    gv_rem = zstrsflightb04-seatsmax - zstrsflightb04-seatsocc.
    gv_rem_b = zstrsflightb04-seatsmax_b - zstrsflightb04-seatsocc_b.
    gv_rem_f = zstrsflightb04-seatsmax_f - zstrsflightb04-seatsocc_f.
    CALL FUNCTION 'Z_BC400_B30_COMP_PERCENTAGE'
      EXPORTING
        iv_act           = zstrsflightb04-seatsocc + zstrsflightb04-seatsocc_b + zstrsflightb04-seatsocc_f
        iv_max           = zstrsflightb04-seatsmax + zstrsflightb04-seatsmax_b + zstrsflightb04-seatsmax_f
      IMPORTING
        ev_percentage    = gv_perc
      EXCEPTIONS
        division_by_zero = 1
        OTHERS           = 2.

    IF gv_perc < 90 .
      icon_name = 'ICON_LED_GREEN'.
    ELSE.
      icon_name = 'ICON_LED_RED'.
    ENDIF.

    IF sy-subrc <> 0.
      MESSAGE '나누는 중에 오류가 발생했습니다.' TYPE 'E'.
    ENDIF.
  ENDIF.
  .

ENDMODULE.
*&---------------------------------------------------------------------*
*& Module SET_BOOK_SCREEN OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE set_book_screen OUTPUT.
  SELECT SINGLE *
    INTO CORRESPONDING FIELDS OF zstrsbookb04
    FROM sbook
    WHERE carrid = zallflightb30-carrid
      AND connid = zallflightb30-connid
      AND fldate = zallflightb30-fldate
      AND bookid = zallflightb30-bookid.

  IF sy-subrc <> 0.
    CLEAR zstrsbookb04.
    MESSAGE 'carrid, connid, fldate, bookid를 입력해주세용~' TYPE 'I'.
  ENDIF.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module SET_CUS_SCREEN OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE set_cus_screen OUTPUT.
  SELECT SINGLE *
      INTO CORRESPONDING FIELDS OF zstrscustomb04
      FROM scustom
      WHERE id = zallflightb30-customid.

  IF sy-subrc <> 0.
    CLEAR zstrscustomb04.
    MESSAGE '제대로된 고객 id를 입력해주세용~' TYPE 'I'.
  ENDIF.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module STATUS_0200 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE status_0200 OUTPUT.
  SET PF-STATUS 'S200'.
  SET TITLEBAR 'T200'.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module SET_CUST_INFO OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE set_cust_info OUTPUT.
  IF zallflightb30-customid IS NOT INITIAL
      AND scustom IS INITIAL.
    SELECT SINGLE *
      FROM scustom
      INTO CORRESPONDING FIELDS OF scustom
     WHERE id = zallflightb30-customid.
  ENDIF.

  IF sy-subrc <> 0.
    MESSAGE '존재하지 않는 고객 정보입니다.' TYPE 'E'.
  ENDIF.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module SEARCH_INFO OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE search_info OUTPUT.
  IF scustom IS NOT INITIAL.
    MOVE-CORRESPONDING scustom TO gs_scustom.
  ENDIF.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module SET_USER_NAME OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE set_user_name OUTPUT.
  IF scustom-name IS NOT INITIAL.
    btn_pretext = scustom-name.
  ELSE.
    btn_pretext = ''.
  ENDIF.

ENDMODULE.
*&---------------------------------------------------------------------*
*& Module SET_VISIT_TEXT OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE set_visit_text OUTPUT.
  DATA: gi_diff TYPE i,
        gs_str  TYPE string.
  IF gv_odate IS INITIAL.
    visit_text = ''.
  ELSE.
    gi_diff = sy-datum - gv_odate.
    gs_str = gi_diff.
    IF gi_diff < 70.
      CONCATENATE '이 고객은 휴면 고객이 아닙니다. 지난 예약 : ' gs_str ' 일 전' INTO visit_text RESPECTING BLANKS.
    ELSE.
      CONCATENATE '이 고객은 휴면 고객입니다. 지난 예약 : ' gs_str ' 일 전' INTO visit_text RESPECTING BLANKS.
    ENDIF.
  ENDIF.

ENDMODULE.
*&---------------------------------------------------------------------*
*& Module SET_ICON OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE set_icon OUTPUT.
  CALL FUNCTION 'ICON_CREATE'
    EXPORTING
      name                  = icon_name
    IMPORTING
      result                = iconfield1
    EXCEPTIONS
      icon_not_found        = 1
      outputfield_too_short = 2
      OTHERS                = 3.
  IF sy-subrc <> 0.
    MESSAGE 'ICON 제작 중 뭔가 문제가 있네용..' TYPE 'E'.
  ENDIF.

ENDMODULE.
*&---------------------------------------------------------------------*
*& Module INIT_BOOK_ALV OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE init_book_alv OUTPUT.
  PERFORM get_book_scol.
  IF go_cont_book IS INITIAL.
    PERFORM get_alv USING go_cont_book go_alv_book 'AREA_BOOK'.

    CLEAR gs_layout_book.
    gs_layout_book-zebra      = 'X'.
    gs_layout_book-cwidth_opt = 'X'.
    gs_layout_book-ctab_fname = 'LT_SCOL'.


    PERFORM set_fieldcat_book.

    SET HANDLER lcl_event_handler=>on_hotspot_click FOR go_alv_book.
    SET HANDLER lcl_event_handler=>on_toolbar_book FOR go_alv_book.
    SET HANDLER lcl_event_handler=>on_user_command FOR go_alv_book.

    CALL METHOD go_alv_book->set_table_for_first_display
      EXPORTING
        i_structure_name              = 'ZTSBOOK_CL204'
        is_layout                     = gs_layout_book
*       it_toolbar_excluding          = gt_uifunc
      CHANGING
        it_outtab                     = gt_book_data
*       it_sort                       = gt_sorter
*       it_filter                     = gt_filter
        it_fieldcatalog               = gt_fcat_book
      EXCEPTIONS
        invalid_parameter_combination = 1
        program_error                 = 2
        too_many_lines                = 3
        OTHERS                        = 4.
    IF sy-subrc <> 0.
      MESSAGE 'Display 중에 오류' TYPE 'E'.
    ENDIF.
  ELSE.
    PERFORM refresh_alv USING go_alv_book.
  ENDIF.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module STATUS_0210 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE status_0210 OUTPUT.
  SET PF-STATUS 'S210'.
  SET TITLEBAR 'T210'.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module INIT_ALV_300 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE init_alv_300 OUTPUT.
  IF go_docking_flight IS INITIAL.
    SELECT *
  FROM ztsflight_cl204
  INTO CORRESPONDING FIELDS OF TABLE gt_sflight_r
  WHERE carrid = sflight-carrid.
    CLEAR gt_sflight_r.

    CHECK sy-subrc = 0.
**********************************************************************
    CREATE OBJECT go_docking_flight     "docking container
      EXPORTING
        repid     = sy-repid
        dynnr     = sy-dynnr
        side      = cl_gui_docking_container=>dock_at_bottom
        extension = 200.

    CREATE OBJECT go_splitter_flight    "splitter container
      EXPORTING
        parent  = go_docking_flight
        rows    = 1
        columns = 2.

    CALL METHOD go_splitter_flight->get_container     "container 분리
      EXPORTING
        row       = 1
        column    = 1
      RECEIVING
        container = go_cont_flight_l.

    CALL METHOD go_splitter_flight->get_container
      EXPORTING
        row       = 1
        column    = 2
      RECEIVING
        container = go_cont_flight_r.

    CREATE OBJECT go_alv_flight_l
      EXPORTING
        i_parent = go_cont_flight_l.

    CREATE OBJECT go_alv_flight_r
      EXPORTING
        i_parent = go_cont_flight_r.

    PERFORM set_fieldcat_flight.
    PERFORM set_layout_flight.

    SET HANDLER lcl_event_handler=>on_double_click FOR go_alv_flight_l.
    SET HANDLER lcl_event_handler=>on_double_click FOR go_alv_flight_r.
    SET HANDLER lcl_event_handler=>on_user_command FOR go_alv_flight_l.
    SET HANDLER lcl_event_handler=>on_before_user_command FOR go_alv_flight_l.

    CALL METHOD go_alv_flight_l->set_table_for_first_display
      EXPORTING
        i_structure_name              = 'ZTSFLIGHT_CL204'
      CHANGING
        it_outtab                     = gt_sflight_l
        it_fieldcatalog               = gt_fcat_sflight_l
      EXCEPTIONS
        invalid_parameter_combination = 1
        program_error                 = 2
        too_many_lines                = 3
        OTHERS                        = 4.
    IF sy-subrc <> 0.
      MESSAGE '데이터 조회 중 오류 발생' TYPE 'E'.
    ENDIF.

    CALL METHOD go_alv_flight_r->set_table_for_first_display
      EXPORTING
        i_structure_name              = 'ZTSFLIGHT_CL204'
        is_layout                     = gs_layo_sflight
      CHANGING
        it_outtab                     = gt_sflight_r
        it_fieldcatalog               = gt_fcat_sflight_r
      EXCEPTIONS
        invalid_parameter_combination = 1
        program_error                 = 2
        too_many_lines                = 3
        OTHERS                        = 4.
    IF sy-subrc <> 0.
      MESSAGE '데이터 조회 중 오류 발생' TYPE 'E'.
    ENDIF.

  ENDIF.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module INIT_ALV_0400 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE init_alv_0400 OUTPUT.
  IF go_docking_custom IS INITIAL.
    CREATE OBJECT go_docking_custom
      EXPORTING
        side      = cl_gui_docking_container=>dock_at_bottom
        extension = 300
        repid     = sy-repid
        dynnr     = sy-dynnr.

    CREATE OBJECT go_alv_custom
      EXPORTING
        i_parent = go_docking_custom.

    PERFORM get_custom_data.
    PERFORM set_layout_custom.
    PERFORM set_fieldcat_custom.

    SET HANDLER lcl_event_handler=>on_toolbar FOR go_alv_custom.
    SET HANDLER lcl_event_handler=>on_user_command FOR go_alv_custom.
    SET HANDLER lcl_event_handler=>on_button_click FOR go_alv_custom.


    CALL METHOD go_alv_custom->set_table_for_first_display
      EXPORTING
*       i_buffer_active               =
*       i_bypassing_buffer            =
*       i_consistency_check           =
        i_structure_name              = 'ZTSCUSTOM_CL204'
*       is_variant                    =
*       i_save                        =
*       i_default                     = 'X'
        is_layout                     = gs_layout_custom
*       is_print                      =
*       it_special_groups             =
*       it_toolbar_excluding          =
*       it_hyperlink                  =
*       it_alv_graphics               =
*       it_except_qinfo               =
*       ir_salv_adapter               =
      CHANGING
        it_outtab                     = gt_scustom
        it_fieldcatalog               = gt_fcat_custom
*       it_sort                       =
*       it_filter                     =
      EXCEPTIONS
        invalid_parameter_combination = 1
        program_error                 = 2
        too_many_lines                = 3
        OTHERS                        = 4.
    IF sy-subrc <> 0.
      MESSAGE 'Display 중 에러 발생' TYPE 'E'.
    ENDIF.

  ENDIF.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module STATUS_0410 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE status_0410 OUTPUT.
  SET PF-STATUS 'S410'.
* SET TITLEBAR 'xxx'.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module INIT_ALV_0410 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE init_alv_0410 OUTPUT.
  IF go_cont_sbook IS INITIAL.
    PERFORM get_alv USING go_cont_sbook go_alv_sbook 'SUB_AREA'.

*    PERFORM get_sbook_data.
*    PERFORM set_layout.
*    PERFORM set_fieldcat.

*    SET HANDLER lcl_event_handler=>on_button_click FOR go_alv_sbook.

    CALL METHOD go_alv_sbook->set_table_for_first_display
      EXPORTING
*       i_buffer_active               =
*       i_bypassing_buffer            =
*       i_consistency_check           =
        i_structure_name              = 'ZTSBOOK_CL204'
*       is_variant                    =
*       i_save                        =
*       i_default                     = 'X'
        is_layout                     = gs_layout_sbook
*       is_print                      =
*       it_special_groups             =
*       it_toolbar_excluding          =
*       it_hyperlink                  =
*       it_alv_graphics               =
*       it_except_qinfo               =
*       ir_salv_adapter               =
      CHANGING
        it_outtab                     = gt_sbook
        it_fieldcatalog               = gt_fcat_sbook
*       it_sort                       =
*       it_filter                     =
      EXCEPTIONS
        invalid_parameter_combination = 1
        program_error                 = 2
        too_many_lines                = 3
        OTHERS                        = 4.
    IF sy-subrc <> 0.
      MESSAGE 'Display 중 에러 발생' TYPE 'E'.
    ENDIF.

  ENDIF.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module STATUS_0420 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE status_0420 OUTPUT.
 SET PF-STATUS 'S420'.
* SET TITLEBAR 'xxx'.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module STATUS_0310 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE status_0310 OUTPUT.
 SET PF-STATUS 'S310'.
* SET TITLEBAR 'xxx'.
ENDMODULE.
