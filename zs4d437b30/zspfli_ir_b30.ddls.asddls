@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view (root) - Spfli'
@Metadata : {ignorePropagatedAnnotations: true}
define root view entity ZSPFLI_IR_B30 as select from spfli
    association to sairport as _Sairfrom on $projection.Airpfrom = _Sairfrom.id
    association to sairport as _Sairto on $projection.Airpto = _Sairto.id
// composition of target_data_source_name as _association_name
{
    key carrid as Carrid,
    key connid as Connid,
    countryfr as Countryfr,
    cityfrom as Cityfrom,
    airpfrom as Airpfrom,
    countryto as Countryto,
    cityto as Cityto,
    airpto as Airpto,
    fltime as Fltime,
    deptime as Deptime,
    arrtime as Arrtime,
    @Semantics.quantity.unitOfMeasure: 'Distid'
    distance as Distance,
    distid as Distid,
    fltype as Fltype,
    period as Period,
    _Sairfrom.name as Airfrname,
    _Sairto.name as Airtoname
}
