@AbapCatalog.sqlViewName: 'ZCDSSCARR_B30_S'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Scarr CDS View'
@Metadata.ignorePropagatedAnnotations: true
@OData.publish: true
@OData.entitySet.name: 'ScarrSet'
define view ZCDSSCARR_B30 as select from scarr
{
    key carrid as Carrid,
    carrname as Carrname,
    currcode as Currcode,
    url as Url
}
