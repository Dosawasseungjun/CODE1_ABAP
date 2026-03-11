@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'text table test cds view'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZCDSTTTEST_B30 as select from zttttest_b30
    association[*] to zttttest_b30t as _Text
        on $projection.CodeId = _Text.code_id
{
    key code_id as CodeId,
    created_date as CreatedDate,
    _Text.code_desc as Description
}
