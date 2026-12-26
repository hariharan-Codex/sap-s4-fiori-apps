@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Leave request - app view'
@Metadata.ignorePropagatedAnnotations: true

@UI.headerInfo: {
  typeName: 'Leave Request',
  typeNamePlural: 'Leave Requests',
  title: { value: 'LeaveID' },
  description: { value: 'EmployeeID' }
}

define root view entity ZC_EmpLeaveReq
  provider contract transactional_query
  as projection on ZI_EmpLeaveReq
{
      @UI.facet: [{ id: 'General', type: #IDENTIFICATION_REFERENCE,
                    label: 'Leave Details', position: 10 }]
      @UI: { lineItem: [{ position: 10 }], identification: [{ position: 10 }] }
      @EndUserText.label: 'Leave ID'
  key LeaveID,

      @UI: { lineItem: [{ position: 20 }], identification: [{ position: 20 }],
             selectionField: [{ position: 10 }] }
      @EndUserText.label: 'Employee ID'
      EmployeeID,

      @UI: { lineItem: [{ position: 30 }], identification: [{ position: 30 }] }
      @EndUserText.label: 'Leave Type'
      LeaveType,

      @UI: { lineItem: [{ position: 40 }], identification: [{ position: 40 }] }
      @EndUserText.label: 'Start Date'
      StartDate,

      @UI: { lineItem: [{ position: 50 }], identification: [{ position: 50 }] }
      @EndUserText.label: 'End Date'
      EndDate,

      @UI: { lineItem: [{ position: 60, criticality: 'Criticality' }],
             identification: [{ position: 60, criticality: 'Criticality' }],
             selectionField: [{ position: 20 }] }
      @EndUserText.label: 'Status (N/A/R)'
      Status,

      @UI.hidden: true
      StatusText,

      @UI.hidden: true
      Criticality,

      LastChangedAt
}
