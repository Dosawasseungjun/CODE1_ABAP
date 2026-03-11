class ZCL_ZGWMEMBER_B30_DPC_EXT definition
  public
  inheriting from ZCL_ZGWMEMBER_B30_DPC
  create public .

public section.
protected section.

  methods MEMBERSET_CREATE_ENTITY
    redefinition .
  methods MEMBERSET_GET_ENTITY
    redefinition .
  methods MEMBERSET_GET_ENTITYSET
    redefinition .
  methods MEMBERSET_UPDATE_ENTITY
    redefinition .
  methods MEMBERSET_DELETE_ENTITY
    redefinition .
private section.
ENDCLASS.



CLASS ZCL_ZGWMEMBER_B30_DPC_EXT IMPLEMENTATION.


  METHOD memberset_create_entity.
    DATA: ls_entity TYPE ZCL_ZGWmember_B30_MPC=>ts_member,
          ls_data   TYPE zn2member_b30.

    io_data_provider->read_entry_data(
      IMPORTING es_data = ls_entity
    ).

    CHECK sy-subrc = 0.
      MOVE-CORRESPONDING ls_entity TO ls_data.
      ls_data-ernam = sy-uname.
      ls_data-erdat = sy-datum.
      ls_data-erzet = sy-uzeit.

      INSERT zn2member_b30 FROM ls_data.
      IF sy-subrc = 0.
        MOVE-CORRESPONDING ls_entity TO er_entity.
        MOVE-CORRESPONDING ls_data TO er_entity.
      ENDIF.
  ENDMETHOD.


  method MEMBERSET_DELETE_ENTITY.
    DATA: ls_data TYPE zn2member_b30.

    IF it_key_tab IS NOT INITIAL.
      LOOP AT it_key_tab INTO DATA(ls_key).
        ls_data-(ls_key-name) = ls_key-value.
      ENDLOOP.
      DELETE zn2member_b30 FROM ls_data.
    ENDIF.
  endmethod.


  method MEMBERSET_GET_ENTITY.
    DATA: ls_member TYPE zn2member_b30.
    LOOP AT it_key_tab INTO DATA(ls_key).
        ls_member-(ls_key-name) = ls_key-value.
    ENDLOOP.

    SELECT SINGLE *
      FROM zn2member_b30
      INTO CORRESPONDING FIELDS OF er_entity
      WHERE id = ls_member-id.
  endmethod.


  method MEMBERSET_GET_ENTITYSET.
    DATA: lv_where_clause TYPE string,
          lt_orderby      TYPE /iwbep/t_mgw_tech_order,
          lv_orderby      TYPE string.

    " 1. WHERE 절 가져오기
    lv_where_clause = io_tech_request_context->get_osql_where_clause( ).

    " 2. 정렬(Order By) 정보 가져오기
    lt_orderby = io_tech_request_context->get_orderby( ).

    " 3. 정렬 정보를 문자열로 변환 (간단한 구현 예시)
    LOOP AT lt_orderby INTO DATA(ls_order).
      IF lv_orderby IS NOT INITIAL.
        lv_orderby = lv_orderby && `, `.
      ENDIF.
      lv_orderby = lv_orderby && ls_order-property.
      IF ls_order-order = 'desc'.
        lv_orderby = lv_orderby && ` DESCENDING`.
      ENDIF.
    ENDLOOP.

    " 4. SELECT 문에 ORDER BY 추가
    IF lv_orderby IS INITIAL.
      lv_orderby = 'PRIMARY KEY'. " 기본 정렬값 설정
    ENDIF.

    SELECT * FROM zn2member_b30
      INTO CORRESPONDING FIELDS OF TABLE et_entityset
      WHERE (lv_where_clause)
      ORDER BY (lv_orderby). " 동적 정렬 적용
  endmethod.


  METHOD memberset_update_entity.
    DATA: ls_entity TYPE zcl_zgwmember_b30_mpc=>ts_member,
          ls_data TYPE zn2member_b30.

    LOOP AT it_key_tab INTO DATA(ls_key).
      ls_data-(ls_key-name) = ls_key-value.
    ENDLOOP.

    io_data_provider->read_entry_data(
      IMPORTING
        es_data = ls_entity
     ).

    SELECT SINGLE *
      FROM zn2member_b30
      INTO ls_data
      WHERE id = ls_data-id.

    CHECK sy-subrc = 0.
      MOVE-CORRESPONDING ls_entity TO ls_data.
      ls_data-aenam = sy-uname.
      ls_data-aedat = sy-datum.
      ls_data-aezet = sy-uzeit.
      UPDATE zn2member_b30 FROM ls_data.
      MOVE-CORRESPONDING ls_entity TO er_entity.
      MOVE-CORRESPONDING ls_data TO er_entity.
  ENDMETHOD.
ENDCLASS.
