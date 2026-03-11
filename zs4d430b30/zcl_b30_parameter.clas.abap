CLASS zcl_b30_parameter DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_b30_parameter IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    SELECT
*    FROM /LRN/C_Employee_Ann
      FROM zb30_c_employeequeryp(
   p_target_curr = 'JPY'
 , p_date = @sy-datum
)
    FIELDS employeeid,
           firstname,
           lastname,
           departmentid,

           dd,
           AssistantFullName,
           CompanyAffiliation,

           CurrencyCode,
           AnnualSalaryConverted,
           MonthlySalaryConverted
    INTO TABLE @DATA(result).

    out->write( result ).

  ENDMETHOD.
ENDCLASS.
