@AbapCatalog.sqlViewName: 'ZVCDSJCC'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'zvcds_01_basic_view'
@Metadata.ignorePropagatedAnnotations: true
define view zvcds_01_basic_view
  with parameters p_vuelo : abap.chart( 2 )
  as select from /dmo/flight
{
 key carrier_id as CarrierId,
 key flight_date as FlightDate,
 price as Price,
 currency_code as CurrencyCode,
 plane_type_id as PlaneTypeId,
 seats_max as SeatsMax
} where carrier_id = $parameters.p_vuelo
