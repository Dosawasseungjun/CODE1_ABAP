@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'department cds view'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZB30_R_DEPARTMENT as select from zb30depment
    // 하나의 부서는 여러명의 직원을 가질 수 있다.
    association[0..*] to ZB30_R_EMPLOYEE as _Employee
        on $projection.Id = _Employee.DepartmentId
    // 부서장은 부서당 1명 또는 없다.
    association[0..1] to ZB30_R_EMPLOYEE as _Head
        on $projection.HeadId = _Head.EmployeeId
    // 조수는 부서당 1명이다.
    association [1..1] to ZB30_R_EMPLOYEE as _Assistant
        on $projection.AssistantId = _Assistant.EmployeeId
{
    key id as Id,
    description as Description,
    head_id as HeadId,
    assistant_id as AssistantId,
    created_by as CreatedBy,
    created_at as CreatedAt,
    local_last_changed_by as LocalLastChangedBy,
    local_last_changed_at as LocalLastChangedAt,
    last_changed_at as LastChangedAt,
    _Employee,
    _Head,
    _Assistant
}
