@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view (root)'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZSFLIGHT_IR_B30 as select from sflight
    association to scarr as _Scarr on $projection.Carrid = _Scarr.carrid 
 composition[0..*] of ZSBOOK_I_B30 as _Item
{
    key carrid as Carrid,
    key connid as Connid,
    key fldate as Fldate,
    @Semantics.amount.currencyCode: 'Currency'
    price as Price,
    // 1. 현재 총 수익 (예약석 * 단가)
    // @Aggregation.default: #SUM // UI상에서 동적 합계 
    @Semantics.amount.currencyCode: 'Currency'
    cast(
        cast(price as abap.fltp) * cast(seatsocc as abap.fltp)
        as abap.dec(15, 2)
    ) as CurrentRevenue,
    
    // 2. 최대 잠재 수익(전체 좌석수 * 단가)
    // @Aggregation.default: #SUM // UI상에서 동적 합계 
    @Semantics.amount.currencyCode: 'Currency'
    cast(
        cast(price as abap.fltp) * cast(seatsmax as abap.fltp)
        as abap.dec(15, 2)
    ) as MaxRevenue,
    case 
        when $projection.Percentage >= 95.0 then 3 // green
        when $projection.Percentage >= 20.0 then 2 // yellow
        when $projection.Percentage >= 10.0 then 1 // red
        else 0 // unknown
    end as PercentageCriticality2, // 색상코드 필드
    currency as Currency,
    planetype as Planetype,
    seatsmax as Seatsmax,
    seatsocc as Seatsocc,
    seatsmax - seatsocc as Seatsremain,
    case 
        when $projection.Seatsremain > 50 then 3 // green
        when $projection.Seatsremain > 20 then 2 // yellow
        when $projection.Seatsremain > 1 then 1 // red
        else 0 // unknown
    end as SeatsremainCriticality, // 색상코드 필드
    
    cast((cast(seatsocc as abap.fltp) / cast(seatsmax as abap.fltp) * 100.0) as abap.dec( 5, 2 ))  as Percentage,
    case 
        when $projection.Percentage > 90.0 then 3 // green
        when $projection.Percentage > 50.0 then 2 // yellow
        when $projection.Percentage > 0.0 then 1 // red
        else 0 // unknown
    end as PercentageCriticality, // 색상코드 필드
    @Semantics.amount.currencyCode: 'Currency'
    paymentsum as Paymentsum,
    seatsmax_b as SeatsmaxB,
    seatsocc_b as SeatsoccB,
    seatsmax_f as SeatsmaxF,
    seatsocc_f as SeatsoccF, 
    _Scarr,
    _Scarr.carrname as Carrname,
    _Item
}
