@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS Join practice'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZCDSJOIN_B30 as select from S4D430_Booking as b
    // inner join stravelag as l on b.agencynum = l.agencynum
    // left outer join stravelag as l on b.agencynum = l.agencynum
    right outer join stravelag as l on b.agencynum = l.agencynum
{
    key l.agencynum as Agencynum,
    key b.carrid,
    key b.connid,
    key b.fldate,
    key b.bookid,
    l.name as Name,
    l.street as Street,
    l.postbox as Postbox,
    l.postcode as Postcode,
    l.city as City,
    l.country as Country
}
