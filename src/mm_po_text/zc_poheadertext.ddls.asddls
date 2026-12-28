@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Purchase Order with Virtual Header Note'
@Metadata.ignorePropagatedAnnotations: true

@UI.headerInfo: {
  typeName: 'Purchase Order',
  typeNamePlural: 'Purchase Orders'
}

define view entity ZC_POHeaderText
  as select from ZI_POHeaderText
{
      @UI: { lineItem: [{ position: 10 }], selectionField: [{ position: 10 }] }
      @EndUserText.label: 'Purchase Order'
  key PurchaseOrder,

      @UI: { lineItem: [{ position: 20 }], selectionField: [{ position: 20 }] }
      @EndUserText.label: 'Company Code'
      CompanyCode,

      @UI: { lineItem: [{ position: 30 }] }
      @EndUserText.label: 'Order Type'
      OrderType,

      @UI: { lineItem: [{ position: 40 }] }
      @EndUserText.label: 'Supplier'
      Supplier,

      @UI: { lineItem: [{ position: 50 }] }
      @EndUserText.label: 'Supplier Name'
      SupplierName,

      @UI: { lineItem: [{ position: 60 }] }
      @EndUserText.label: 'Order Date'
      OrderDate,

      @UI: { lineItem: [{ position: 70 }] }
      @EndUserText.label: 'Header Note (Virtual)'
      @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZCL_PO_HEADER_TEXT'
      cast( '' as abap.char(60) ) as HeaderNote
}
