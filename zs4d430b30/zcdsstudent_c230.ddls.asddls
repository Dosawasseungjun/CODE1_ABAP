@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS students'' item'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZCDSSTUDENT_C230 as select from ztstudent_c230
    association[*] to ztstudent_c230t as _Text
        on $projection.ItemId = _Text.item_id
{
    key item_id as ItemId,
    item_type as ItemType,
    serial_num as SerialNum,
    // association
    _Text,
    _Text[ 1: langu = $session.system_language ].item_text as ItemText
    
}
