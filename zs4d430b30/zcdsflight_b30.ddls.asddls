@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Flight CDS View'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZCDSFLIGHT_B30 as select from sflight
{
    key carrid as Carrid,
    key connid as Connid,
    key fldate as Fldate,
    @Semantics.amount.currencyCode: 'Currency'
    price as Price,
    currency as Currency,
    planetype as Planetype,
    seatsmax as Seatsmax,
    seatsocc as Seatsocc,
    @Semantics.amount.currencyCode: 'Currency'
    paymentsum as Paymentsum,
    seatsmax_b as SeatsmaxB,
    seatsocc_b as SeatsoccB,
    seatsmax_f as SeatsmaxF,
    seatsocc_f as SeatsoccF,
    
    // 사칙연산, cast, literal
    seatsmax - seatsocc as SeatsRemain,
    cast( '20260224' as abap.dats ) as Dats,
    cast( '20260224' as abap.fltp ) as FloatPoint,
    100 as IntValue,
    '9999' as NUMC8Value,
    'Hello' as CharValue,
    // data element 사용 + preserving type , 같은 타입끼리 바꾸려해서 warning 뜨는데 그걸 막아줌 
    cast( '20260224' as /dmo/travel_id preserving type )  as TravelID
}
