@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Union CDS View'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZCDSUNION_B30
  as select from /DMO/I_Carrier
{
  key AirlineID as Airline_ID,
      Name,
      'Hello'   as Hello
}
where
  CurrencyCode = 'GBP'

// union // 중복제거가 일어남
union all // union 하려면 필드들의 이름이 동일해야한다.

select from /DMO/I_Airport
{
  key AirportID as Airline_ID,
      Name,
      'Hell2'  as Hello
}
