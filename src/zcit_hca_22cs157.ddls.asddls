@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Order Header Consumption View'
@Search.searchable: true
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZCIT_HCA_22CS157
  provider contract transactional_query
  as projection on ZCIT_HIY_22CS157
{
  key SalesDocument,
  SalesDocumentType,
  OrderReason,
  SalesOrganization,
  DistributionChannel,
  Division,
  @Search.defaultSearchElement: true
  SalesOffice,
  SalesGroup,
  @Semantics.amount.currencyCode: 'Currency'
  NetPrice,
  Currency,
  LocalCreatedBy,
  LocalCreatedAt,
  LocalLastChangedBy,
  LocalLastChangedAt,
  /* Associations */
  _salesitem : redirected to composition child ZCIT_ICA_22CS157
}
