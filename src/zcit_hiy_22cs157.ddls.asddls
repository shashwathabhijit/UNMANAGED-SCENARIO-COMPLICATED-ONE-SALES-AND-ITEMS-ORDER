@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Root Interface View for 22CS157 Header'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZCIT_HIY_22CS157 as select from zcit_ht_22cs157 as salesHeader
composition [0..*] of ZCIT_IIX_22CS157 as _salesitem
{
  key salesdocument as SalesDocument,
  salesdocumenttype as SalesDocumentType,
  orderreason as OrderReason,
  salesorganization as SalesOrganization,
  distributionchannel as DistributionChannel,
  division as Division,
  salesoffice as SalesOffice,
  salesgroup as SalesGroup,
  @Semantics.amount.currencyCode: 'Currency'
  netprice as NetPrice,
  currency as Currency,
  @Semantics.user.createdBy: true
  local_created_by as LocalCreatedBy,
  @Semantics.systemDateTime.createdAt: true
  local_created_at as LocalCreatedAt,
  @Semantics.user.lastChangedBy: true
  local_last_changed_by as LocalLastChangedBy,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed_at as LocalLastChangedAt,
  /* Associations */
  _salesitem
}
