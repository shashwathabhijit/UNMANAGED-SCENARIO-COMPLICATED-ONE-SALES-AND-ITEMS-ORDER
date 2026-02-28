@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Child Interface View for 22CS157 Items'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType: {
  serviceQuality: #X,
  sizeCategory: #S,
  dataClass: #MIXED
}
define view entity ZCIT_IIX_22CS157 as select from zcit_i_22cs157
association to parent ZCIT_HIY_22CS157 as _salesHeader
  on $projection.SalesDocument = _salesHeader.SalesDocument
{
  key salesdocument as SalesDocument,
  key salesitemnumber as SalesItemnumber,
  material as Material,
  plant as Plant,
  @Semantics.quantity.unitOfMeasure: 'Quantityunits'
  quantity as Quantity,
  quantityunits as Quantityunits,
  @Semantics.user.createdBy: true
  local_created_by as LocalCreatedBy,
  @Semantics.systemDateTime.createdAt: true
  local_created_at as LocalCreatedAt,
  @Semantics.user.lastChangedBy: true
  local_last_changed_by as LocalLastChangedBy,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed_at as LocalLastChangedAt,
  /* Associations */
  _salesHeader
}
