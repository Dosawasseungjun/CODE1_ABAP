@AbapCatalog.sqlViewName: 'ZCDSFLT2_B30_S'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Flight CDS View2'
@Metadata.ignorePropagatedAnnotations: true
@OData.publish: true
@OData.entitySet.name: 'Flights'
define view ZCSDSFLIGHT2_B30 as select from sflight as f
    inner join scarr as _Carrier on f.carrid = _Carrier.carrid
    association to ZCDSSCARR2_B30 as _Scarr 
        on sflight.carrid = _Scarr.Carrid
{   
    key f.carrid as Carrid,
    key f.connid as Connid,
    key f.fldate as Fldate,
    _Carrier.carrname as CarrierName,
    @EndUserText.label: '가격'
    @Semantics.amount.currencyCode: 'Currency'
    f.price as Price,
    @Semantics.amount.currencyCode: true
    f.currency as Currency,
    f.planetype as Planetype,
    
    // planetype에 있는 문자열 A340을 B111로 변경
    replace(f.planetype, 'A340', 'B111') as ReplaceStr,
    // planetype에 있는 문자열 2번째 자리부터 3글자 자르기 (1-based)
    cast(substring(f.planetype, 2, 3) as abap.char(3) )  as SubStr,
    // Left부터 5글자 자르기
    left(f.planetype, 5) as LeftStr,
    // 소문자로 변경
    lower(f.carrid) as LowerStr,
    
    
    f.seatsmax as Seatsmax,
    
    
    div(f.seatsmax, 10) as DivResults, // 10으로 나눈 몫
    mod(f.seatsmax, 10) as ModResults, // 10으로 나눈 나머지
    division(f.paymentsum, 3, 1) as DivisionResults, // 3으로 나눠서 소숫점 1자리까지 표시 (버림) 
    round(f.paymentsum, 1) as RoundResults, // 소숫점 반올림해서 1자리까지 표시
    
    // concat : concatanate
    concat('Carrid, Connid: ', 
            concat_with_space(f.carrid,
                concat_with_space(',', f.connid, 1) , 1
            ) 
           )    as ConcatResults,
    
    
    
    f.seatsocc as Seatsocc,
    @Semantics.amount.currencyCode: 'Currency'
    f.paymentsum as Paymentsum,
    f.seatsmax_b as SeatsmaxB,
    f.seatsocc_b as SeatsoccB,
    f.seatsmax_f as SeatsmaxF,
    f.seatsocc_f as SeatsoccF
    
    //
//    _Scarr,
    
    // 경로 표현식은 내부 조인이 일어나므로, 조인에 필요한 필드가 선언되어 있어야함
    // 따라서 _spfli 연결시 사용되는 _Scarr.Carrid를 별도 선언함
//    _Scarr.Carrid as Carrier, // spfli를 세팅하려면 이게 필요하다. 한번 가져와야함
//    _Scarr._spfli as _Spfli 
    
}
