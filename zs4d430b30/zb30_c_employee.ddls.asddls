@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'employee cds view propagate'
@ObjectModel.usageType : {
    serviceQuality: #D,
    sizeCategory: #M,
    dataClass: #MASTER
}
@Metadata.ignorePropagatedAnnotations: false
define view entity ZB30_C_EMPLOYEE as select from ZB30_R_EMPLOYEE
{
    key EmployeeId,
    FirstName,
    LastName,
    BirthDate,
    EntryDate,
    AnnualSalary,
    CurrencyCode,
    CreatedBy,
    CreatedAt,
    LocalChangedBy,
    LocalChangedAt,
    LastChangedAt
}
