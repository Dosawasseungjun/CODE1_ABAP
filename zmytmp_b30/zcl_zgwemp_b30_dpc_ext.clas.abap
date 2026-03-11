class ZCL_ZGWEMP_B30_DPC_EXT definition
  public
  inheriting from ZCL_ZGWEMP_B30_DPC
  create public .

public section.
protected section.

  methods EMPLOYEESET_CREATE_ENTITY
    redefinition .
  methods EMPLOYEESET_GET_ENTITY
    redefinition .
  methods EMPLOYEESET_GET_ENTITYSET
    redefinition .
  methods EMPLOYEESET_UPDATE_ENTITY
    redefinition .
  methods EMPLOYEESET_DELETE_ENTITY
    redefinition .
private section.
ENDCLASS.



CLASS ZCL_ZGWEMP_B30_DPC_EXT IMPLEMENTATION.


  method EMPLOYEESET_CREATE_ENTITY.
* POST 요청을 통해 실제 DB Table에 데이터를 추가하는 과정
* Body에 담긴 생성 데이터를 io_data_provider를 통해 가져옴
* DB Table에 Insert 후, 처리 결과를 er_entity로 전달
    DATA: ls_entity TYPE ZCL_ZGWEMP_B30_MPC=>ts_employee,
          ls_data TYPE ztempinfo_b30.

    " es_data에 Request Body(JSON) 정보가 들어옴
    io_data_provider->read_entry_data(
      IMPORTING es_data = ls_entity
    ).
    CHECK sy-subrc = 0.
    MOVE-CORRESPONDING ls_entity TO ls_data.

    " 실제 DB에 추가하기 전, 데이터 작업 가능
    ls_data-memo = '생성 : create'.

    INSERT ztempinfo_b30 FROM ls_data.
    IF sy-subrc = 0.
      MOVE-CORRESPONDING ls_entity TO er_entity.
    ENDIF.
  endmethod.


  method EMPLOYEESET_DELETE_ENTITY.
*DELETE 요청을 통해서 실제 테이블 데이터를 삭제할 수 있다.
*IT_KEY_TAB 파라미터에 들어온 값을 가지고
*해당되는 데이터를 DB Table에서 삭제
    " 1. DB 테이블과 동일한 구조의 변수 선언
    " 2. it_key_tab 파라미터에 들어온 값으로 변수에 키값 세팅
    " 3. 변수에 해당하는 레코드를 db table에서 삭제
    DATA: ls_data TYPE ztempinfo_b30.
    IF it_key_tab IS NOT INITIAL.
      LOOP AT it_key_tab INTO DATA(ls_key_tab).
        ls_data-(ls_key_tab-name) = ls_key_tab-value.
      ENDLOOP.
      DELETE ztempinfo_b30 FROM ls_data.
    ENDIF.
  endmethod.


  method EMPLOYEESET_GET_ENTITY.
    DATA: ls_data TYPE ztempinfo_b30.

    LOOP AT it_key_tab INTO DATA(ls_key).
      ls_data-(ls_key-name) = ls_key-value.

*      CASE ls_key-name.
*      	WHEN 'Empid'.
*          ls_data-empid = ls_key-value.
*      	WHEN 'Projid'.
*          ls_data-projid = ls_key-value.
*      	WHEN OTHERS.
*      ENDCASE.
    ENDLOOP.

    SELECT SINGLE *
      FROM ztempinfo_b30
      INTO @DATA(ls_result)
      WHERE   empid = @ls_data-empid
        AND projid = @ls_data-projid.

    IF sy-subrc = 0.
      MOVE-CORRESPONDING ls_result TO er_entity.
    ENDIF.
  endmethod.


  METHOD employeeset_get_entityset.
*    IF iv_filter_string IS INITIAL.
*      SELECT *
*      FROM ztempinfo_b30
*      INTO CORRESPONDING FIELDS OF TABLE et_entityset.
*    ELSE.
*      SELECT *
*      FROM ztempinfo_b30
*      INTO CORRESPONDING FIELDS OF TABLE et_entityset
*      WHERE (iv_filter_string).
*    ENDIF.
*    DATA: lr_memo TYPE /IWBEP/T_COD_SELECT_OPTIONS.
*    IF it_filter_select_options IS INITIAL.
*      SELECT *
*      FROM ztempinfo_b30
*      INTO CORRESPONDING FIELDS OF TABLE et_entityset.
*    ELSE.
*      LOOP AT it_filter_select_options INTO DATA(ls_filter).
*        CASE ls_filter-property.
*          WHEN 'Memo'.
*            APPEND LINES OF ls_filter-select_options TO lr_memo.
*          WHEN OTHERS.
*        ENDCASE.
*      ENDLOOP.
*
*      SELECT *
*        FROM ztempinfo_b30
*        INTO CORRESPONDING FIELDS OF TABLE et_entityset
*        WHERE Memo In lr_memo.
*    ENDIF.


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

    SELECT * FROM ztempinfo_b30
      INTO CORRESPONDING FIELDS OF TABLE et_entityset
      WHERE (lv_where_clause)
      ORDER BY (lv_orderby). " 동적 정렬 적용

*    IF lv_where_clause IS INITIAL.
*      SELECT * FROM ztempinfo_b30
*        INTO CORRESPONDING FIELDS OF TABLE et_entityset.
*    ELSE.
*      SELECT * FROM ztempinfo_b30
*        INTO CORRESPONDING FIELDS OF TABLE et_entityset
*        WHERE (lv_where_clause).
*    ENDIF.
  ENDMETHOD.


  method EMPLOYEESET_UPDATE_ENTITY.
*put 요청을 통해서 실제 테이블에 데이터를 변경하는 과정
*BODY에 담긴 변경 대상 데이터를 io_data_provider로 얻어옴
*DB Update 진행
    DATA: ls_entity TYPE ZCL_ZGWEMP_B30_MPC=>ts_employee,
          ls_data TYPE ztempinfo_b30.

    io_data_provider->read_entry_data(
      IMPORTING
        es_data = ls_entity
    ).

    SELECT SINGLE *
      FROM ztempinfo_b30
      INTO ls_data
      WHERE empid = ls_entity-empid
        AND projid = ls_entity-projid.

    CHECK sy-subrc = 0.
*      ASSIGN COMPONENT gs_excel_data-col OF STRUCTURE gs_itab TO <fs>.
*        <fs> = gs_excel_data-value.
      MOVE-CORRESPONDING ls_entity TO ls_data.
      UPDATE ztempinfo_b30 FROM ls_data.
      MOVE-CORRESPONDING ls_entity TO er_entity. "동작 안함.. 왜?
  endmethod.
ENDCLASS.
