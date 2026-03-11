 CLASS zcl_b30_path_expr DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_B30_PATH_EXPR IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    SELECT
    FROM zb30_c_employeequery
    FIELDS employeeid,
           firstname,
           lastname,
           departmentid,
           dd,
           AssistantName,
           \_Department\_Assistant-LastName as AssistantLastName
    INTO TABLE @DATA(result).

    out->write( result ).

  ENDMETHOD.
ENDCLASS.
