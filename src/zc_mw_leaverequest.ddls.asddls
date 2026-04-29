@EndUserText.label: 'Leave Request Projection'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
@Search.searchable: true
define root view entity ZC_MW_LeaveRequest
  provider contract transactional_query
  as projection on ZI_MW_LeaveRequest
{
  key RequestUUID,

      @Search.defaultSearchElement: true
      @Search.fuzzinessThreshold: 0.8
      EmployeeName,

      StartDate,
      EndDate,
      Status,

      LocalCreatedBy,
      LocalCreatedAt,
      LocalLastChangedBy,
      LocalLastChangedAt,
      LastChangedAt
}
