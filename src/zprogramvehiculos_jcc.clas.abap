CLASS zprogramvehiculos_jcc DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  INTERFACES if_oo_adt_classrun.
  DATA: gs_caracteristicas type zcl_vehiculo_jcc=>ty_caracteristicas.
  CLASS-DATA lcl_vehiculo.

  PROTECTED SECTION.
  DATA go_vehiculo_1 type ref TO zcl_vehiculo_jcc.



  PRIVATE SECTION.
ENDCLASS.



CLASS zprogramvehiculos_jcc IMPLEMENTATION.

METHOD if_oo_adt_classrun~main.
    create obJECT go_vehiculo_1.
    go_vehiculo_1 = new #(  ).
    data(go_vehiculo_2) = new zcl_vehiculo_jcc(  ).
     go_vehiculo_1 = go_vehiculo_2.

    go_vehiculo_1->set_precio( exporting iv_precio = 30000 ).

*   Esta variable es lo mismo que la declaracion de arriba
*   go_vehiculo->set_precio( 30000 )

    go_vehiculo_2->set_precio(  20000 ).

    go_vehiculo_1->get_precio( IMPORTING ev_precio = data(gv_precio) ).
    out->write( gv_precio ).

    go_vehiculo_2->get_precio( IMPORTING ev_precio = data(gv_precio2) ).
    out->write( gv_precio2 ).
    zcl_vehiculo_jcc=>set_modelo( 'SERIE 5' ).

*    zcl_vehiculo_jcc=>set_marca( 'BMW' ).

  out->write( zcl_vehiculo_jcc=>tipo_veh_electrico ).
  DATA(go_autobus) = new zcl_autobus_jcc(  ).
  go_autobus->set_precio( 100000 ).
  out->write( go_autobus->get_precio2(  ) ).



ENDMETHOD.
ENDCLASS.

