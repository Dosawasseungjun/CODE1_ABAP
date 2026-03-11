@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'SBOOK CDS View'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZCDSBOOK_B30 with parameters
    paCarrid : s_carr_id,
    paConnid : s_conn_id,
    @Environment.systemField: #SYSTEM_DATE
    paDate : s_date
  as select from sbook
{
  key carrid     as Carrid,
  key connid     as Connid,
  key fldate     as Fldate,
  key bookid     as Bookid,
      $parameters.paDate as ParamDate, // field 형태로 출력
      customid   as Customid,
      custtype   as Custtype,
      case custtype
        when 'P' then 'Private Customer'
        when 'B' then 'Business Customer'
        else '응 없어~'
      end        as Cust_Text,
      smoker     as Smoker,
      @Semantics.quantity.unitOfMeasure: 'Wunit'
      luggweight as Luggweight,
      
      // unit conversion = 무게의 단위를 바꾼다. 따라서 annotation이 필요함
      @Semantics.quantity.unitOfMeasure: 'Wunit'
      unit_conversion( quantity => luggweight,
                       source_unit => wunit,
                       target_unit => cast('LB' as abap.unit),
                       error_handling => 'FAIL_ON_ERROR' 
                       ) as Luggweig_conv, 

      case when luggweight > 20 and luggweight <= 40 then 'B'
           when luggweight > 40 then 'A'
           else ''
      end        as Lugg_State,

      // complex case
      case
        when class != 'F' then ( case when wunit = 'KG' and luggweight > 20 then 'X'
                                    when wunit = 'LB' and luggweight > 40 then 'LX'
                                end )
      end        as Complex_unit,



      wunit      as Wunit,
      invoice    as Invoice,
      class      as Class,
      case class
        when 'F' then 'First'
        when 'C' then 'Business'
        when 'Y' then 'Economy'
        else '잘못된 유형의 좌석코드 입니다'
      end        as Class_Text,
      @Semantics.amount.currencyCode: 'Forcurkey'
      forcuram   as Forcuram,
      forcurkey  as Forcurkey,
      
      // currency conversion
      @Semantics.amount.currencyCode: 'Forcurkey'
      currency_conversion(
        amount => forcuram,
        source_currency => forcurkey,
        target_currency => cast('KRW' as abap.cuky),
        exchange_rate_date => fldate,
        error_handling => 'SET_TO_NULL' 
      ) as Currency_conv,
      
      @Semantics.amount.currencyCode: 'Loccurkey'
      loccuram   as Loccuram,
      loccurkey  as Loccurkey,
      order_date as OrderDate,
      counter    as Counter,
      agencynum  as Agencynum,
      cancelled  as Cancelled,
      reserved   as Reserved,
      passname   as Passname,
      passform   as Passform,
      passbirth  as Passbirth,
      
      //session
      $session.client as SyClient,
      $session.system_date as Today,
      $session.system_language as SystemLangu,
      $session.user as UserName,
      $session.user_date as UserDate,
      $session.user_timezone as syTimezone
      
      
}
where
  luggweight > 20
  and forcurkey = 'USD'  // 환율 변경이 안되는 경우 함수에서 오류를 뱉으니 안전장치로 해둠 
  // and fldate = $session.user_date // where절에서 $session을 쓸수 있다는 걸 알 수 있다.
  and carrid = $parameters.paCarrid
  and connid = $parameters.paConnid
