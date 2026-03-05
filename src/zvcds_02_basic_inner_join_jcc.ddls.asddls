@AbapCatalog.sqlViewName: 'ZVCDSJCC2'
@AbapCatalog.compiler.compareFilter: true
@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'inner_join'

define view zvcds_02_basic_inner_join_jcc
  with parameters p_vuelos2 : abap.char( 2 ) //le puedes poner el nombre que quieras da igual si coincide con el otro Dfenition
  as select from zvcds_01_basic_view(p_vuelo:$parameters.p_vuelos2) as vuelos

    inner join   /dmo/connection                   as connection on vuelos.CarrierId = connection.carrier_id
{

  key vuelos.CarrierId,
  key vuelos.FlightDate,
      connection.airport_from_id as AirportFromId,
      connection.airport_to_id   as AirportToId,
      vuelos.Price,
      vuelos.CurrencyCode,
      vuelos.PlaneTypeId,
      vuelos.SeatsMax

}
