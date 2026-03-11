@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help Carrid'
@Metadata.ignorePropagatedAnnotations: true
@Search.searchable: true
//@ObjectModel.resultSet.sizeCategory: #XS -- dropdown list로
define view entity ZVH_CARRIER_B30 as select from /DMO/I_Carrier
{
    @Search.defaultSearchElement: true -- SearchBar 검색대상
    @Search.fuzzinessThreshold: 0.8
    @ObjectModel.text.element: [ 'Name' ]
    @UI.textArrangement: #TEXT_FIRST
    key AirlineID,
    @Search.defaultSearchElement: true -- SearchBar 검색대상
    @Search.fuzzinessThreshold: 0.8
    @ObjectModel.text.element: [ 'AirlineID' ]
    @UI.textArrangement: #TEXT_LAST
    Name,
    @Search.defaultSearchElement: true -- SearchBar 검색대상
    @Search.fuzzinessThreshold: 0.8
    CurrencyCode
}
