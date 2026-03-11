@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'interface view - Item'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZSBOOK_I_B30 as select from sbook
association to parent ZSFLIGHT_IR_B30 as _Header
    on $projection.Carrid = _Header.Carrid
        and $projection.Connid = _Header.Connid
        and $projection.Fldate = _Header.Fldate
{
    key carrid as Carrid,
    key connid as Connid,
    key fldate as Fldate,
    key bookid as Bookid,
    customid as Customid,
    custtype as Custtype,
    smoker as Smoker,
    @Semantics.quantity.unitOfMeasure: 'Wunit'
    luggweight as Luggweight,
    wunit as Wunit,
    invoice as Invoice,
    class as Class,
    @Semantics.amount.currencyCode: 'Forcurkey'
    forcuram as Forcuram,
    forcurkey as Forcurkey,
    @Semantics.amount.currencyCode: 'Loccurkey'
    loccuram as Loccuram,
    loccurkey as Loccurkey,
    order_date as OrderDate,
    counter as Counter,
    agencynum as Agencynum,
    cancelled as Cancelled,
    reserved as Reserved,
    passname as Passname,
    passform as Passform,
    passbirth as Passbirth,
    _Header // Make association public
}
