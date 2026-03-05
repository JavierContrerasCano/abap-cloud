@AbapCatalog.sqlViewName: 'ZVCDSJCC3'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Asosociation'
@Metadata.ignorePropagatedAnnotations: true
/*+[hideWarning] { "IDS" : [ "CARDINALITY_CHECK" ]  } */
define view zvcds_03_assoc_jcc as select from /dmo/flight
association to /dmo/flight as _flight on /dmo/flight.carrier_id  =_flight.carrier_id
                                      and /dmo/flight.carrier_id  =_flight.carrier_id
                                      
 association [1..1] to /dmo/connection as _conection on /dmo/flight.carrier_id =  _conection.airport_to_id

{
key /dmo/flight.carrier_id as CarrierId,
key /dmo/flight.connection_id as ConnectionId,
key /dmo/flight.flight_date as FlightDate,
/dmo/flight.price as Price,
/dmo/flight.currency_code as CurrencyCode,
/dmo/flight.plane_type_id as PlaneTypeId,
/dmo/flight.seats_max as SeatsMax,
/dmo/flight.seats_occupied as SeatsOccupied,_flight
}
