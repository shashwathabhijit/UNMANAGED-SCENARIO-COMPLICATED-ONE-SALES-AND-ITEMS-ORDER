@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Order Item Consumption View'
@Search.searchable: true
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZCIT_ICA_22CS157
  as projection on ZCIT_IIX_22CS157
{
  key SalesDocument,
  key SalesItemnumber,
  @Search.defaultSearchElement: true
  Material,
  Plant,
  @Semantics.quantity.unitOfMeasure: 'Quantityunits'
  Quantity,
  Quantityunits,
  LocalCreatedBy,
  LocalCreatedAt,
  LocalLastChangedBy,
  LocalLastChangedAt,
  /* Associations */
  _salesHeader : redirected to parent ZCIT_HCA_22CS157
}
