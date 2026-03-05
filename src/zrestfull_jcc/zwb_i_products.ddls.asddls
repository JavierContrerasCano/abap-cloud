@AbapCatalog.sqlViewName: 'ZWB_I_PRD'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Products interfaces'
@Metadata.ignorePropagatedAnnotations: true
define root view zwb_i_products
  as select from zproduct_jcc
{

  key p_number      as PNumber,
      name          as Name,
      description   as Description,
      stock         as Stock,
      price         as Price,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_Currency', element: 'Currency'} }]
      currency_code as CurrencyCode,
      manufacturer  as Manufacturer,
      category      as Category,
      reg_date      as RegDate

}
