@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS Customer class view'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZCDSCUSCLASS_B30 as select from sbuspart as b
    inner join scustom as c on b.buspartnum = c.id
//    association[0..*] to I_DomainFixedValue as _Domain
//        on  _Domain.SAPDataDictionaryDomain = 'S_CUSTTYPE'

    association[0..*] to I_DomainFixedValueText as _CusttypeText
        on _CusttypeText.SAPDataDictionaryDomain = 'S_CUSTTYPE'
{
    key b.buspartnum as Buspartnum,
    c.name as Name,
    c.custtype as Custtype,
    
    // _Domain[ 1: DomainValue = $projection.Custtype ]._DomainFixedValueText[1: Language = $session.system_language ].DomainText as CusttypeText,
    _CusttypeText[1: Language = $session.system_language and DomainValue = $projection.Custtype ].DomainText,
    
    case when cast(c.discount as abap.int1)  >= 20 then 
        case c.custtype
                when 'B' then 'VB'
                when 'P' then 'VP'
                else '' 
            end 
        else 
            case c.custtype
                when 'B' then 'B'
                when 'P' then 'P'
                else '' 
            end
    end as CusClass,
    
    case $projection.CusClass 
        when 'VB' then 'VIP 고객(기업)'
        when 'VP' then 'VIP 고객(개인)'
        when 'B' then '고객(기업)'
        else '고객(개인)'
    end as CustClassName,
    
    b.buspatyp as Buspatyp,
    c.discount as Discount,
//    _Domain
    _CusttypeText
}

