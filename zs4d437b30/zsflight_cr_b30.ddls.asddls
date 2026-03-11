@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View (root, Projection view)'
@Metadata : {ignorePropagatedAnnotations: false, allowExtensions: true}
@Search.searchable: true
@ObjectModel.semanticKey: [ 'Carrid', 'Connid' ]
define root view entity ZSFLIGHT_CR_B30 
    as projection on ZSFLIGHT_IR_B30
{
    @Search.defaultSearchElement: true
    @Consumption.valueHelpDefinition: [{ entity : { name: 'ZVH_CARRIER_B30', element: 'AirlineID' } ,
        additionalBinding: [{ localElement: 'Currency' , element: 'CurrencyCode'}]}]
    @ObjectModel.text.element: [ 'Carrname' ]
    @UI.textArrangement: #TEXT_LAST
    key Carrid,
    @Consumption.valueHelpDefinition: [{ entity : { name: '/DMO/I_Connection_StdVH', element: 'ConnectionID' } ,
            additionalBinding: [{ localElement: 'Carrid' , element: 'AirlineID', usage: #FILTER_AND_RESULT}]}]
//    @Consumption.filter : {
//        selectionType: #SINGLE,
//        multipleSelections: false,
//        defaultValue: '17'
//    }
    key Connid,
    key Fldate,
    Price,
    @Search : {defaultSearchElement: true}
    Currency,
    Planetype,
    Seatsmax,
    Seatsocc,
    // @UI.lineItem: [{ position: 20, label: '항공편 이름' }] 여기서 annotation 지워도 metadata extension에 있어서 ㄱㅊ
    @Search : {defaultSearchElement: true, fuzzinessThreshold: 0.8 }
    Carrname,
    Paymentsum,
    SeatsmaxB,
    SeatsoccB,
    SeatsmaxF,
    SeatsoccF,
    Seatsremain,
    SeatsremainCriticality,
    Percentage,
    PercentageCriticality,
    PercentageCriticality2,
    CurrentRevenue,
    MaxRevenue,
    _Item: redirected to composition child ZSBOOK_C_B30
}
