CLASS z01_poo_instance_oo DEFINITION
  PUBLIC

  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
    DATA: go_vehiculo TYPE REF TO zcl_vehiculo_jcc.



  PROTECTED SECTION.

  PRIVATE SECTION.

ENDCLASS.



CLASS Z01_POO_INSTANCE_OO IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    CREATE OBJECT go_vehiculo.
    go_vehiculo = NEW #(  ).

    DATA(go_vehiculo_2) = NEW zcl_vehiculo_jcc(  ).
* HAY 3 FORMAS

*    go_vehiculo->set_precio( exporting iv_precio = 30000 ).
*    go_vehiculo->set_precio( iv_precio = 30000 ).

    go_vehiculo_2 = go_vehiculo.
    go_vehiculo->set_precio( 30000 ).
    go_vehiculo_2->set_precio( 20000 ).

    go_vehiculo->get_precio( IMPORTING ev_precio = data(gv_precio) ).
    out->write( gv_precio ).
    go_vehiculo_2->get_precio( IMPORTING ev_precio = gv_precio ).
    out->write( gv_precio ).

    zcl_vehiculo_jcc=>set_modelo( 'SERIE 5' ).
*    zcl_vehiculo_jcc=>marca( 'BMW' ).
    data gs_carasteristicas type zcl_vehiculo_jcc=>ty_caracteristicas.







  ENDMETHOD.
ENDCLASS.
