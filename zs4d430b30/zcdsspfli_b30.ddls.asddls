@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'spfli CDS View'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZCDSSPFLI_B30
  as select from spfli as sf
  // cardinality 생략시 기본값은 [0..1]
  association [0..1] to ZCDSSCARR2_B30   as _Carrier
  // on sf.carrid = _Carrier.Carrid // db table에서 가져오기
                                                    on  $projection.Carrid = _Carrier.Carrid // entity에서 가져오기
  // check table인 _Carrier에서는 Carrid만 key field이다. - foreign key의 조건으로 알맞다.

  association [*]    to ZCSDSFLIGHT2_B30 as _Flight on  $projection.Carrid = _Flight.Carrid
                                                    and $projection.Connid = _Flight.Connid
{
  key carrid              as Carrid,
  key connid              as Connid,
      cityfrom            as Cityfrom,
      cityto              as Cityto,
      @Semantics.quantity.unitOfMeasure : 'Distid'
      distance            as Distance,
      distid              as Distid,
      min(_Flight[Seatsocc = Seatsmax ].Fldate) as minFlight, // Filter 걸기
      max(_Flight.Fldate) as maxFlight,
      count( distinct _Flight.Fldate ) as cntFlight,
      _Carrier.Url        as Url,
      _Flight
      // _Flight.Fldate as FlgihtDate  // 내부에서 join을 한다. - ad-hoc이라고 부른다.
      // _Flight._Carrset.CarrName // association 되어있는 뷰 안에 또 association되어있는 뷰에 접근할 수 있다 ㄷㄷ
}
group by
  carrid,
  connid,
  cityfrom,
  cityto,
  distance,
  distid,
  _Carrier.Url


// where carrid = 'AZ'
// where _Flight.Seatsocc > 100 //카디널리티가 *로 설정되어 있으므로 사용불가
// where _Carrier.Url like '%www%'
