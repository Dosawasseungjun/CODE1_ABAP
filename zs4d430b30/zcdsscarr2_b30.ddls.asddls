// B30 한승준꺼
@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Scarr CDS View 2'
@Metadata.ignorePropagatedAnnotations: true
@OData.entitySet.name: 'Scarr'
define view entity ZCDSSCARR2_B30 as select from scarr // old version과 다르게 view entity라고 써있다. 위에 anotation으로 SQLViewName도 없다.
    association[0..*] to I_CurrencyText as _Text
        on $projection.Currcode = _Text.Currency
    association[*] to ZCDSSPFLI_B30 as _spfli
        on scarr.carrid = _spfli.Carrid
{
    key carrid as Carrid, 
    carrname as Carrname,
    currcode as Currcode,
    url as Url,
    _spfli,
    _Text,
    _Text[ 1: Language = $session.system_language ].CurrencyName as CurrName
    /*
        CDS는 차세대 View로 편리하다.  
        주석은 CDS에 한정해서 가능하다. 
        Dictionary 같은곳에다가 주석하려고 하면 안될 것이다.
    */
}
