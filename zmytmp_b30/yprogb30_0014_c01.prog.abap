*&---------------------------------------------------------------------*
*& Include          YPROGB30_0014_C01
*&---------------------------------------------------------------------*

CLASS lcl_event_handler DEFINITION.
  PUBLIC SECTION.
    CLASS-METHODS: on_double_click
      FOR EVENT double_click OF cl_gui_alv_grid
      IMPORTING es_row_no e_column sender,

      on_hotspot_click FOR EVENT hotspot_click
      OF cl_gui_alv_grid
      IMPORTING es_row_no e_column_id sender.

ENDCLASS.

CLASS lcl_event_handler IMPLEMENTATION.
  METHOD on_double_click.
    IF sender = go_alv.
      READ TABLE gt_data INTO gs_data INDEX es_row_no-row_id.

      IF sy-subrc <> 0.
        MESSAGE i075(bc405_408).
      ENDIF.

      DATA: lv_rem TYPE I,
            lv_rem_c TYPE string,
            lv_str TYPE string.

      lv_rem = gs_data-seatsmax - gs_data-seatsocc.
      lv_rem_c = lv_rem.
      CONCATENATE '잔여석은 ' lv_rem_c '석 남았습니다.' INTO lv_str RESPECTING BLANKS.
      MESSAGE lv_str TYPE 'I'.
    ENDIF.
  ENDMETHOD.

  METHOD on_hotspot_click.
    IF sender = go_alv.
      MESSAGE es_row_no-row_id && `번째 줄의 ` && e_column_id-fieldname && ` HOTSPOT을 누르셨습니다 ㅋㅋ`  TYPE 'I'.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
