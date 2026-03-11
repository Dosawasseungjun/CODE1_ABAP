*&---------------------------------------------------------------------*
*& Report ZPROGB00_0030
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zprogb30_0040_1.

DATA: go_docking  TYPE REF TO cl_gui_docking_container,
      go_splitter TYPE REF TO cl_gui_splitter_container,
      go_cont_l   TYPE REF TO cl_gui_container,
      go_cont_r   TYPE REF TO cl_gui_container,
      go_alv_l    TYPE REF TO cl_gui_alv_grid,
      go_alv_r    TYPE REF TO cl_gui_alv_grid,
      ok_code     TYPE sy-ucomm.

" Tree 관련 변수 선언
DATA: go_tree TYPE REF TO cl_gui_simple_tree,
      gs_node TYPE mtreesnode,
      gt_node TYPE TABLE OF mtreesnode.

CLASS: lcl_node_event_handler DEFINITION DEFERRED. "deferred는 class내용은 뒤에 나오니까, 선언 먼저 하겠다는 뜻 = 선행선언
DATA: go_node_event_handler TYPE REF TO lcl_node_event_handler.

CLASS lcl_node_event_handler DEFINITION.
  PUBLIC SECTION.
    METHODS:
      double_click FOR EVENT node_double_click OF cl_gui_simple_tree IMPORTING node_key.
ENDCLASS.

CLASS lcl_node_event_handler IMPLEMENTATION.
  METHOD double_click.
    MESSAGE node_key TYPE 'E' DISPLAY LIKE 'S'.
  ENDMETHOD.
ENDCLASS.

START-OF-SELECTION.

  CALL SCREEN 100.

MODULE init_container OUTPUT.
  IF go_docking IS INITIAL.
    "Docking Container 생성
    CREATE OBJECT go_docking
      EXPORTING
        side      = cl_gui_docking_container=>dock_at_top
        extension = 1000
        repid     = sy-repid
        dynnr     = sy-dynnr.

    " Container 영역 분할 (1행 2열로)
    CREATE OBJECT go_splitter
      EXPORTING
        parent  = go_docking
        rows    = 2
        columns = 1.

    " 분할된 영역의 Container를 각각 가져오기
    CALL METHOD go_splitter->get_container
      EXPORTING
        row       = 2
        column    = 1
      RECEIVING
        container = go_cont_l.

    CALL METHOD go_splitter->get_container
      EXPORTING
        row       = 1
        column    = 1
      RECEIVING
        container = go_cont_r.

  ENDIF.
ENDMODULE.

MODULE status_0100 OUTPUT.
  SET PF-STATUS 'S100'.
  SET TITLEBAR 'T100'.
ENDMODULE.

MODULE user_command_0100 INPUT.
  CASE ok_code.
    WHEN 'BACK'.
      LEAVE TO SCREEN 0.
    WHEN OTHERS.
  ENDCASE.
ENDMODULE.

MODULE exit INPUT.
  CASE ok_code.
    WHEN 'EXIT'.
      LEAVE TO SCREEN 0.
    WHEN 'CANCEL'.
      LEAVE PROGRAM.
    WHEN OTHERS.
  ENDCASE.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module INIT_TREE OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE init_tree OUTPUT.
  IF go_tree IS INITIAL.
    CREATE OBJECT go_tree
      EXPORTING
        parent                      = go_cont_r
        node_selection_mode         = cl_gui_simple_tree=>node_sel_mode_single
      EXCEPTIONS
        lifetime_error              = 1
        cntl_system_error           = 2
        create_error                = 3
        failed                      = 4
        illegal_node_selection_mode = 5
        OTHERS                      = 6.
    IF sy-subrc = 0.
      PERFORM add_node.
      PERFORM set_node_events.
    ENDIF.
  ENDIF.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Form add_node
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM add_node .
  CLEAR gs_node.
  gs_node-node_key  = 'ROOT'. "최상위 노드- 이름은 자유롭게 해도 된다.
  gs_node-isfolder  = 'X'.
  gs_node-text      = 'TREE Header'.
  gs_node-relatkey  = ' '.
  gs_node-n_image   = '@5C@'.   "Icon
  gs_node-exp_image = '@5B@'.   "Icon
  APPEND gs_node TO gt_node.

  CLEAR gs_node.
  gs_node-node_key  = 'LV11'.
  gs_node-isfolder  = 'X'.
  gs_node-text      = '자식노드'.
  gs_node-relatkey  = 'ROOT'.
  gs_node-n_image   = '@5C@'.   "Icon
  gs_node-exp_image = '@5B@'.   "Icon
  APPEND gs_node TO gt_node.

  CLEAR gs_node.
  gs_node-node_key  = 'LV21'.
  gs_node-isfolder  = 'X'.
  gs_node-text      = '형제노드'.
  gs_node-relatkey  = 'ROOT'.
  gs_node-n_image   = '@5C@'.   "Icon
  gs_node-exp_image = '@5B@'.   "Icon
  APPEND gs_node TO gt_node.

  CLEAR gs_node.
  gs_node-node_key  = 'LV12'.
  gs_node-isfolder  = 'X'.
  gs_node-text      = '자식노드의 자식노드'.
  gs_node-relatkey  = 'LV11'.
  gs_node-n_image   = '@5C@'.   "Icon
  gs_node-exp_image = '@5B@'.   "Icon
  APPEND gs_node TO gt_node.

  CLEAR gs_node.
  gs_node-node_key  = 'LV22'.
  gs_node-isfolder  = 'X'.
  gs_node-text      = '형제노드의 자식노드'.
  gs_node-relatkey  = 'LV21'.
  gs_node-n_image   = '@5C@'.   "Icon
  gs_node-exp_image = '@5B@'.   "Icon
  APPEND gs_node TO gt_node.

  CLEAR gs_node.
  gs_node-node_key  = 'LV32'.
  gs_node-isfolder  = 'X'.
  gs_node-text      = '형제노드의 자식노드의 형제노드'.
  gs_node-relatkey  = 'LV21'.
  gs_node-n_image   = '@5C@'.   "Icon
  gs_node-exp_image = '@5B@'.   "Icon
  APPEND gs_node TO gt_node.

  CALL METHOD go_tree->add_nodes
    EXPORTING
      table_structure_name           = 'MTREESNODE'
      node_table                     = gt_node
    EXCEPTIONS
      error_in_node_table            = 1
      failed                         = 2
      dp_error                       = 3
      table_structure_name_not_found = 4
      others                         = 5
          .
  IF sy-subrc <> 0.
*   Implement suitable error handling here
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form set_node_events
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_node_events .
  DATA: lt_events TYPE cntl_simple_events,
        ls_event TYPE cntl_simple_event.

  CREATE OBJECT go_node_event_handler.
  SET HANDLER: go_node_event_handler->double_click FOR go_tree.

  "tree 객체에도, 실행할 이벤트가 어떤건지 알려줘야 함
  ls_event-eventid = cl_gui_simple_tree=>eventid_node_double_click.
  " Tree가 속한 화면 (100번)의 PAI를 먼저 실행
  ls_event-appl_event = 'X'.
  APPEND ls_event TO lt_events.

  go_tree->set_registered_events(
    EXPORTING
      events                    =  lt_events        " Event Table
    EXCEPTIONS
      cntl_error                = 1                " cntl_error
      cntl_system_error         = 2                " cntl_system_error
      illegal_event_combination = 3                " ILLEGAL_EVENT_COMBINATION
      others                    = 4
  ).
  IF SY-SUBRC <> 0.

  ENDIF.
ENDFORM.
