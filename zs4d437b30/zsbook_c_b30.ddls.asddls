@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection view - Item'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZSBOOK_C_B30 as projection on ZSBOOK_I_B30
{
    key Carrid,
    key Connid,
    key Fldate,
    key Bookid,
    Customid,
    Custtype,
    Smoker,
    @Semantics.quantity.unitOfMeasure: 'Wunit'
    Luggweight,
    Wunit,
    Invoice,
    Class,
    @Semantics.amount.currencyCode: 'Forcurkey'
    Forcuram,
    Forcurkey,
    @Semantics.amount.currencyCode: 'Loccurkey'
    Loccuram,
    Loccurkey,
    OrderDate,
    Counter,
    Agencynum,
    Cancelled,
    Reserved,
    Passname,
    Passform,
    Passbirth,
    /* Associations */
    _Header: redirected to parent ZSFLIGHT_CR_B30
}
