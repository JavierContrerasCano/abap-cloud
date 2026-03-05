CLASS zcl_autobus_jcc DEFINITION
  PUBLIC
  INHERITING FROM zcl_vehiculo_jcc
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    METHODS set_precio REDEFINITION.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_autobus_jcc IMPLEMENTATION.
  METHOD set_precio.
*    super->set_precio( iv_precio ).
    me->precio = iv_precio * '0.90'.

  ENDMETHOD.

ENDCLASS.
