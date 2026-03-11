@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS parameter'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZCDSPARMETER_B30
  as select from ZCDSBOOK_B30(
                 paCarrid: 'AA',
                 paConnid: '0017',
                 paDate:  '20260101' )   
{
    key Carrid,
    key Connid,
    key Fldate,
    key Bookid,
    ParamDate,
    Customid,
    Custtype,
    Cust_Text,
    Smoker
}
