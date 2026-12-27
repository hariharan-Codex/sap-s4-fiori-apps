@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Leave request - root view'
@Metadata.ignorePropagatedAnnotations: true

define root view entity ZI_EmpLeaveReq
  as select from zemp_leave_req
{
  key leave_id        as LeaveID,
      emp_id          as EmployeeID,
      leave_type      as LeaveType,
      start_date      as StartDate,
      end_date        as EndDate,
      status          as Status,
      case status
        when 'A' then 'Approved'
        when 'R' then 'Rejected'
        else 'New'
      end             as StatusText,
      case status
        when 'A' then 3
        when 'R' then 1
        else 2
      end             as Criticality,
      @Semantics.user.createdBy: true
      created_by      as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at      as CreatedAt,
      @Semantics.user.lastChangedBy: true
      last_changed_by as LastChangedBy,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at as LastChangedAt
}
