@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales KPI Analytical Cube'
@Metadata.ignorePropagatedAnnotations: true


@Analytics.dataCategory: #CUBE
define view entity ZI_SalesKPICube
  as select from vbak
    left outer join kna1 on kna1.kunnr = vbak.kunnr
{
  key vbak.vbeln as SalesOrder,
      vbak.vkorg as SalesOrg,
      vbak.audat as OrderDate,
      vbak.kunnr as Customer,
      kna1.name1 as CustomerName,

      @DefaultAggregation: #SUM
      @Semantics.amount.currencyCode: 'Currency'
      vbak.netwr as NetValue,
      vbak.waerk as Currency
}
