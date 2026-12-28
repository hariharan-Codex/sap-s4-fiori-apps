@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Unmanaged Task Root View'
@Metadata.ignorePropagatedAnnotations: true

@Metadata.allowExtensions: true

define root view entity ZR_TaskUnmanaged
  as select from ztask_unmgd
{
      @EndUserText.label: 'Task ID'
  key task_id as TaskId,

      @EndUserText.label: 'Title'
      title   as Title,

      @EndUserText.label: 'Status'
      status  as Status
}
