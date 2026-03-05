CLASS zcl_vehiculo_jcc DEFINITION
  PUBLIC
  CREATE PUBLIC .

  PUBLIC SECTION.
    DATA matricula TYPE string.

    CONSTANTS: tipo_veh_diesel    TYPE string VALUE 'DIESEL',
               tipo_veh_gasolina  TYPE string VALUE 'GASOLINA',
               tipo_veh_electrico TYPE string VALUE 'ELECTRICO'.

    TYPES: BEGIN OF ty_caracteristicas,
             color      TYPE string,
             neumaticos TYPE string,
           END OF ty_caracteristicas.


    METHODS:set_precio IMPORTING iv_precio TYPE i OPTIONAL,
            get_precio EXPORTING ev_precio TYPE i,
            get_precio2 RETURNING VALUE(rv_precio) type i.



    CLASS-METHODS set_modelo IMPORTING iv_modelo TYPE string.
    CLASS-METHODS set_marca IMPORTING iv_marca TYPE string.
    CLASS-DATA modelo TYPE string.
    CLASS-DATA marca TYPE string.




  PROTECTED SECTION.
  DATA precio TYPE i.


  PRIVATE SECTION.

ENDCLASS.



CLASS zcl_vehiculo_jcc IMPLEMENTATION.


  METHOD set_precio.
    me->precio = iv_precio.

  ENDMETHOD.


  METHOD get_precio.

    ev_precio = me->precio.

  ENDMETHOD.


  METHOD set_modelo.
    modelo = iv_modelo.

  ENDMETHOD.

  METHOD set_marca.
    marca = iv_marca.

  ENDMETHOD.
  METHOD get_precio2.
    rv_precio = me->precio.
  ENDMETHOD.

ENDCLASS.
