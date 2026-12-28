@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Material Stock Alert'
@Metadata.ignorePropagatedAnnotations: true

@Metadata.allowExtensions: true

define view entity ZC_MaterialStock  as select from mard  //MARA is the parent header record
    inner join mara on mara.matnr = mard.matnr //MARD is a child
{
  key mard.matnr as Material,
  key mard.werks as Plant,
  key mard.lgort as StorageLocation,
  
  @Semantics.quantity.unitOfMeasure: 'BaseUnit'
  mard.labst as AvailableStock,

  case 
  when mard.labst <= 0 then 'Out of Stock'
  when mard.labst < 50 then 'Low Stock'
  else 'Healthy' end as StockStatus,

  mara.meins as BaseUnit,

  case 
  when mard.labst <= 0 then 1
  when mard.labst < 50 then 2
  else 3 end as Criticality
}
