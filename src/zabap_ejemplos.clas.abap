CLASS zabap_ejemplos DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
    DATA: lv_num  TYPE i VALUE 0,
          lv_num2 TYPE i VALUE 1.


  PROTECTED SECTION.
  PRIVATE SECTION.



ENDCLASS.



CLASS ZABAP_EJEMPLOS IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*    IF lv_num >= lv_num2.
*      out->write( | La variable lnum es mayor a lnum2| ).
*    ELSE.
*      out->write( | la variable lnum2 es inferior a lv_num| ).
*    ENDIF.
*
*    DATA(lv_get_time) = cl_abap_context_info=>get_system_time( ).
*    DATA(lv_time) = COND #( WHEN lv_get_time < '120000' THEN | { lv_get_time TIME = ISO  } AM |  ).
*
*        out->write( lv_time ).
*
*
*    DATA LV_RESULT TYPE I.
*    WHILE lv_result < 50.
*      lv_result = LV_NUM + LV_NUM2.
*      out->write( |  Resultado  { lv_result } |  ).
*
*      lv_num = lv_num2.
*      out->write( |  Valor del primer numero { lv_num } |  ).
*
*      lv_num2 = lv_result.
*      out->write( |  Valor segundo numero { lv_num2 } |  ).
*
*
*      IF lv_result = 55.
*        EXIT.
*      ENDIF.
*
*    ENDWHILE.
*
*    out->write( | El While a finalizado con el numero { lv_result }| ).
*
*
*      data: lv_consumo type i value 10,
*          lv_stock type i value 100,
*          lv_resultado type i.
*
*    while lv_consumo > 0.
*        lv_stock = lv_stock - lv_consumo.
*        lv_resultado = lv_stock.
*        out->write( | El stock actual es  { lv_resultado } | ).
*
*        if lv_stock <= 0.
*        out->write( |La comprobacion de stock a finalizado| ).
*        exit.
*        ENDIF.
*    ENDWHILE.



*    DATA: BEGIN OF ls_empleados_info,
*
*            BEGIN OF info,
*              id         TYPE i VALUE 12345,
*              first_name TYPE string VALUE 'Javier',
*            END OF info,
*
*            BEGIN OF posicion,
*              posicion TYPE string VALUE 'Desarrollador',
*            END OF posicion,
*
*            BEGIN OF salario,
*              salario TYPE i VALUE 11255,
*            END OF salario,
*          END OF ls_empleados_info.
*
*
*    out->write( data = ls_empleados_info name = 'Empleados Info' ).
*
*
*    DATA: lt_tabla  TYPE STANDARD TABLE OF /dmo/agency,
*          ls_tabla  TYPE /dmo/agency,
*          lt_tabla2 LIKE lt_tabla.
*
*    ls_tabla-name = 'JAVIER'.
*    ls_tabla-street = 'CAMILO JOSE CELA'.
*    ls_tabla-postal_code = '23680'.
*    ls_tabla-city = 'ALCALA LA REAL'.
*
***** out->write( ls_tabla ).
*
*
*    INSERT ls_tabla INTO TABLE lt_tabla.
*    out->write( lt_tabla ).
*
*    INSERT VALUE #(  name = 'JAVIER CONTRERAAS'
*    street = 'CAMILO JOSE CELA'
*    postal_code = '23680'
*    city = 'ALCALA LA REAL'    ) INTO TABLE lt_tabla.
*
*    out->write( lt_tabla ).
*
*    out->write( |\n| ).
*    out->write( 'tabla en linea' ).
*
*    INSERT LINES OF lt_tabla INTO TABLE lt_tabla2.
*
*    out->write( lt_tabla2 ).
*


*DATA lt_flight_db TYPE STANDARD TABLE OF zsac_r_material.
*
*
*SELECT FROM /dmo/agency FIELDS * WHERE city = 'Berlin' into table @data(lt_tabla).
*
*if lt_tabla IS NOT INITIAL.
*out->write( lt_tabla ).
*ELSE.
*out->write( | No hay datos en la base de datos | ).
*ENDIF.
 DATA lt_agency TYPE STANDARD TABLE OF /dmo/agency.
    DATA ls_agency TYPE /dmo/agency.
    DATA lv_count  TYPE i.

    SELECT
      FROM /dmo/agency
      FIELDS name
      WHERE city = 'Berlin'
      INTO TABLE @lt_agency.

    IF lt_agency IS INITIAL.
      out->write( |No hay agencias en Berlin| ).
      RETURN.
    ENDIF.

    LOOP AT lt_agency INTO ls_agency.

      lv_count = lv_count + 7.
      IF ls_agency-agency_id = '070'.
        out->write(
          |Encontrada agencia 070: { ls_agency-name }|
        ).
      ENDIF.

    ENDLOOP.
    loop AT lt_agency into ls_agency.
            out->write( | Ciudad: { ls_agency-city }| ).

    ENDLOOP.

    out->write( |Total agencias: { lv_count }| ).















  ENDMETHOD.
ENDCLASS.
