@AbapCatalog.sqlViewName: 'ZCDSEMP_B30_S'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS employ info'
@Metadata.ignorePropagatedAnnotations: true
define view ZCDSEMPINFO_B30 as select from ztempinfo_b30
{
    key empid as EmployNo,
    key projid as ProjectID,
    assigndate as AssignDate,
    role as Role,
    memo as Memo
}
