class ZCL_ZGWHEADITEM_B30_DPC_EXT definition
  public
  inheriting from ZCL_ZGWHEADITEM_B30_DPC
  create public .

public section.

  methods /IWBEP/IF_MGW_APPL_SRV_RUNTIME~GET_EXPANDED_ENTITY
    redefinition .
  methods /IWBEP/IF_MGW_APPL_SRV_RUNTIME~GET_EXPANDED_ENTITYSET
    redefinition .
  methods /IWBEP/IF_MGW_APPL_SRV_RUNTIME~CREATE_DEEP_ENTITY
    redefinition .
protected section.

  methods HEADERSET_GET_ENTITYSET
    redefinition .
  methods ITEMSET_GET_ENTITYSET
    redefinition .
private section.
ENDCLASS.



CLASS ZCL_ZGWHEADITEM_B30_DPC_EXT IMPLEMENTATION.


  method /IWBEP/IF_MGW_APPL_SRV_RUNTIME~CREATE_DEEP_ENTITY.
    TYPES BEGIN OF ts_headerItem.
    INCLUDE TYPE zcl_zgwheaditem_b30_mpc=>ts_header.
    TYPES ItemSet TYPE TABLE OF zcl_zgwheaditem_b30_mpc=>ts_item WITH DEFAULT KEY.
    TYPES END OF ts_headeritem.

    DATA: ls_create_data TYPE ts_headerItem,
          ls_header TYPE zcl_zgwheaditem_b30_mpc=>ts_header,
          lt_item TYPE zcl_zgwheaditem_b30_mpc=>tt_item.

    CASE iv_entity_name.
      WHEN 'Header'.
        io_data_provider->read_entry_data(
          IMPORTING
            es_data = ls_create_data
        ).

        " 받아온 Header-Item 데이터 분리
        MOVE-CORRESPONDING ls_create_data TO ls_header.
        MOVE-CORRESPONDING ls_create_data-itemset TO lt_item.

        " 각 db table에 Update
        INSERT zscarrcl2_b30 FROM ls_header.
          IF sy-subrc = 0.
            INSERT zspflicl2_b30 FROM TABLE lt_item.
            IF sy-subrc <> 0.
              ROLLBACK WORK.
            ENDIF.
          ENDIF.

        "결과 출력
        copy_data_to_ref(
          EXPORTING is_data = ls_create_data
          CHANGING cr_data = er_deep_entity
        ).
      WHEN OTHERS.
    ENDCASE.
  endmethod.


  METHOD /iwbep/if_mgw_appl_srv_runtime~get_expanded_entity.
    TYPES BEGIN OF ty_headerItem.
    INCLUDE TYPE zcl_zgwheaditem_b30_mpc=>ts_header.
    TYPES ItemSet TYPE TABLE OF zcl_zgwheaditem_b30_mpc=>ts_item WITH DEFAULT KEY.
    TYPES END OF ty_headeritem.

    DATA: lv_carrid TYPE s_carr_id,
          ls_header_item TYPE ty_headeritem,
          lv_nav TYPE string VALUE 'ITEMSET'.

    LOOP AT it_key_tab INTO DATA(ls_key).
      IF ls_key-name EQ 'Carrid'.
        MOVE ls_key-value TO lv_carrid.
      ENDIF.
    ENDLOOP.

    SELECT SINGLE *
      FROM zscarrcl2_b30
      INTO CORRESPONDING FIELDS OF ls_header_item
      WHERE carrid = lv_carrid.

    IF sy-subrc = 0.
      SELECT *
        FROM zspflicl2_b30
        INTO CORRESPONDING FIELDS OF TABLE ls_header_item-itemset
        WHERE carrid = lv_carrid.
    ENDIF.

    " 결과 출력 (ER_ENTITY)
    copy_data_to_ref( EXPORTING is_data = ls_header_item CHANGING cr_data = er_entity ).

    " Navigation Property 데이터 처리 완료되었다고 알려주는 파라미터
    INSERT lv_nav INTO TABLE et_expanded_tech_clauses.
  ENDMETHOD.


  method /IWBEP/IF_MGW_APPL_SRV_RUNTIME~GET_EXPANDED_ENTITYSET.
    TYPES BEGIN OF ts_headerItem.
    INCLUDE TYPE zcl_zgwheaditem_b30_mpc=>ts_header.
    TYPES ItemSet TYPE TABLE OF zcl_zgwheaditem_b30_mpc=>ts_item WITH DEFAULT KEY.
    TYPES END OF ts_headeritem.

    TYPES tt_headeritem TYPE STANDARD TABLE OF ts_headeritem WITH DEFAULT KEY.

    DATA: lt_header_item_set TYPE tt_headeritem,
          lt_header_db TYPE TABLE OF zscarrcl2_b30,
          lt_item_db TYPE TABLE OF zspflicl2_b30,
          lv_nav TYPE string VALUE 'ITEMSET'.

    FIELD-SYMBOLS <fs> TYPE ts_headeritem.

    " 1. Header 조회하고, HeaderItem 구조체에 헤더 적용
    SELECT *
      FROM zscarrcl2_b30
      INTO TABLE lt_header_db.

    IF sy-subrc = 0.
      MOVE-CORRESPONDING lt_header_db TO lt_header_item_set.

      " 2-1. HeaDER에 맞는 Item 조회
      SELECT *
        FROM zspflicl2_b30
        FOR ALL ENTRIES IN @lt_header_db
        WHERE carrid = @lt_header_db-carrid
        INTO TABLE @lt_item_db.
      " 2-2. Item 루프 돌면서, HeaderItem 구조체의 ItemSet에 적용
      LOOP AT lt_item_db ASSIGNING FIELD-SYMBOL(<fs_item>).
        UNASSIGN <fs>.
        ASSIGN lt_header_item_set[ carrid = <fs_item>-carrid ] TO <fs>.
        APPEND <fs_item> TO <fs>-itemset.
      ENDLOOP.

      "3. 결과 출력 (ER_ENTITYSET)
      copy_data_to_ref(
        EXPORTING is_data = lt_header_item_set
        CHANGING cr_data = er_entityset
      ).

      INSERT lv_nav INTO TABLE et_expanded_tech_clauses.

    ENDIF.

  endmethod.


  method HEADERSET_GET_ENTITYSET.
    SELECT *
      FROM zscarrcl2_b30
      INTO TABLE et_entityset.
  endmethod.


  method ITEMSET_GET_ENTITYSET.
    DATA: lv_carrid TYPE s_carr_id,
          lt_data TYPE TABLE OF zspflicl2_b30.

    LOOP AT it_key_tab INTO DATA(ls_key).
      IF ls_key-name EQ 'Carrid'.
        MOVE ls_key-value TO lv_carrid.
      ENDIF.
    ENDLOOP.

    SELECT *
      FROM zspflicl2_b30
      INTO TABLE lt_data
      WHERE carrid = lv_carrid.

    IF sy-subrc = 0.
      MOVE-CORRESPONDING lt_data TO et_entityset.
    ENDIF.
  endmethod.
ENDCLASS.
