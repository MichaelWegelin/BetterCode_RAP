@EndUserText.label: 'Leave Request'
@AccessControl.authorizationCheck: #NOT_REQUIRED
define root view entity ZI_MW_LeaveRequest
  as select from zmw_leave_req
{
  key request_uuid as RequestUUID,

      employee_name as EmployeeName,
      start_date    as StartDate,
      end_date      as EndDate,
      status        as Status,

      @Semantics.user.createdBy: true
      local_created_by as LocalCreatedBy,

      @Semantics.systemDateTime.createdAt: true
      local_created_at as LocalCreatedAt,

      @Semantics.user.localInstanceLastChangedBy: true
      local_last_changed_by as LocalLastChangedBy,

      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt,

      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at as LastChangedAt
}
