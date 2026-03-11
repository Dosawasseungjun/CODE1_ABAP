@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'department cds view for query'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZB30_C_DEPARTMENTQUERY
  with parameters
    p_tartget_curr : /dmo/currency_code,
    @EndUserText.label: 'Date of evalutaion'
    @Environment.systemField: #SYSTEM_DATE
    p_date         : abap.dats
  as select from ZB30_C_EMPLOYEEQUERYP( p_target_curr: $parameters.p_tartget_curr , p_date:  $parameters.p_date ) as e
  right outer join ZB30_R_DEPARTMENT as d on e.DepartmentId = d.Id 
{
  d.Id,
  d.Description,

  avg( e.CompanyAffiliation as abap.dec( 11, 1 ) ) as AverageAffiliation,
  @Semantics.amount.currencyCode: 'CurrencyCode'
  sum(e.AnnualSalaryConverted)                     as TotalSalary,
  e.CurrencyCode
}
group by
    d.Id,
    d.Description,
    e.CurrencyCode


