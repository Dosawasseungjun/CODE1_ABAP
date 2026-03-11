//@AbapCatalog.viewEnhancementCategory: [#NONE]
//@AbapCatalog.dataMaintenance: #RESTRICTED
@AbapCatalog : {
    dataMaintenance: #RESTRICTED,
    viewEnhancementCategory: [ #NONE ]
}
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'employee cds'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZB30_R_EMPLOYEE
  as select from zb30employ
  association to ZB30_R_DEPARTMENT as _Department 
    on $projection.DepartmentId = _Department.Id
{
  key employee_id      as EmployeeId,
      first_name       as FirstName,
      last_name        as LastName,
      birth_date       as BirthDate,
      entry_date       as EntryDate,
      department_id    as DepartmentId,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      annual_salary    as AnnualSalary,
      @EndUserText.label: 'CurrCode'
      currency_code    as CurrencyCode,
      created_by       as CreatedBy,
      created_at       as CreatedAt,
      local_changed_by as LocalChangedBy,
      local_changed_at as LocalChangedAt,
      last_changed_at  as LastChangedAt,
      _Department
}
