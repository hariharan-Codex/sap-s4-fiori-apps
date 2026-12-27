@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales KPI Analytical List Page'
@Metadata.ignorePropagatedAnnotations: true


@Analytics.query: true
@UI.headerInfo: { typeName: 'Sales Order', typeNamePlural: 'Sales KPI Analysis' }
@UI.chart: [{
  qualifier: 'SalesByCustomerChart',
  title: 'Net Sales by Customer',
  chartType: #COLUMN,
  dimensions: ['Customer'],
  measures: ['NetValue'],
  dimensionAttributes: [{ dimension: 'Customer', role: #CATEGORY }],
  measureAttributes: [{ measure: 'NetValue', role: #AXIS_1 }]
}]
@UI.presentationVariant: [{
  visualizations: [
    { type: #AS_CHART, qualifier: 'SalesByCustomerChart' },
    { type: #AS_LINEITEM }
  ]
}]
define view entity ZC_SalesKPI_ALP
  as select from ZI_SalesKPICube
{
      @UI.lineItem: [{ position: 10 }]
      @EndUserText.label: 'Sales Order'
  key SalesOrder,

      @UI: { lineItem: [{ position: 20 }], selectionField: [{ position: 10 }] }
      @EndUserText.label: 'Sales Org'
      SalesOrg,

      @UI: { lineItem: [{ position: 30 }], selectionField: [{ position: 20 }] }
      @EndUserText.label: 'Customer'
      @ObjectModel.text.element: ['CustomerName']
      Customer,

      @UI.lineItem: [{ position: 40 }]
      @EndUserText.label: 'Customer Name'
      CustomerName,

      @UI.lineItem: [{ position: 50 }]
      @EndUserText.label: 'Order Date'
      OrderDate,

      @UI: { lineItem: [{ position: 60 }] }
      @EndUserText.label: 'Net Value'
      @Semantics.amount.currencyCode: 'Currency'
      NetValue,

      Currency
}
