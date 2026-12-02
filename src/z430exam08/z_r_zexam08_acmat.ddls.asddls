@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS View'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z_R_ZEXAM08_ACMAT
  as select from zexam08_acmat
{
  key factory_warehouse,
       unit_meas,

  @Semantics.quantity.unitOfMeasure: 'unit_meas'
  sum( quant_warehouse ) as Lagerbelegung
}
group by
  factory_warehouse,
  unit_meas
