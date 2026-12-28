@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Purchase Order Basic View'
@Metadata.ignorePropagatedAnnotations: true


define view entity ZI_POHeaderText
  as select from ekko
    left outer join lfa1 on lfa1.lifnr = ekko.lifnr
{
  key ekko.ebeln as PurchaseOrder,
      ekko.bukrs as CompanyCode,
      ekko.bsart as OrderType,
      ekko.lifnr as Supplier,
      lfa1.name1 as SupplierName,
      ekko.bedat as OrderDate
}
