@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS PRODUCTS PROJECTION'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity Z_WB_C_PRODUCTS as projection on zwb_i_products
{
  key PNumber as ProductNumber,
  Name as Name,
  Description as Description,
  Stock as Stock,
  @Semantics.amount.currencyCode : 'CurrencyCode'
  Price as Price,
  @ObjectModel.text.element: [ 'Price' ]
  CurrencyCode as CurrencyCode,
  Manufacturer as Manufacturer,
  Category as Category,
  RegDate as DataRegistry
}
