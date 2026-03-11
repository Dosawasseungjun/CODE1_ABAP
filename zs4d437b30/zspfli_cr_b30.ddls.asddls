@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View- spfli'
@Metadata : {ignorePropagatedAnnotations: false, allowExtensions: true }
@Search.searchable: true
@ObjectModel.semanticKey: [ 'Carrid', 'Connid' ]
define root view entity ZSPFLI_CR_B30 as projection on ZSPFLI_IR_B30
// composition of target_data_source_name as _association_name
{
    @Search.defaultSearchElement: true
    key Carrid,
    @Consumption.valueHelpDefinition: [{ entity : { name: 'ZVH_CARRIER_B30', element: 'ConnectionID' } ,
            additionalBinding: [{ localElement: 'Carrid' , element: 'AirlineID', usage: #FILTER_AND_RESULT}]}]
    key Connid,
    @Search.defaultSearchElement: true
    Countryfr,
    @Search.defaultSearchElement: true
    Cityfrom,
    @Search.defaultSearchElement: true
    @ObjectModel.text.element: [ 'airfrname' ]
    @UI.textArrangement: #TEXT_FIRST
    Airpfrom,
    @Search.defaultSearchElement: true
    Countryto,
    @Search.defaultSearchElement: true
    Cityto,
    @Search.defaultSearchElement: true
    @ObjectModel.text.element: [ 'airtoname' ]
    @UI.textArrangement: #TEXT_FIRST
    Airpto,
     // Fltime,
     Deptime,
     Arrtime,
    Distance,
    Distid,
    Fltype,
    Period,
    
    Airfrname,
    Airtoname
}
