CLASS zcl_lab_08_invoice_jcc DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    METHODS modificar_empleados IMPORTING out TYPE REF TO if_oo_adt_classrun_out.
    METHODS registrar_empleados IMPORTING out TYPE REF TO if_oo_adt_classrun_out.
    METHODS borrar_empleados IMPORTING out TYPE REF TO if_oo_adt_classrun_out.
    METHODS mostrar_empleados IMPORTING out TYPE REF TO if_oo_adt_classrun_out.



    INTERFACES if_oo_adt_classrun.

    TYPES: BEGIN OF ty_employees,
             id               TYPE  zed_id_jcc,
             nombre           TYPE  zed_nombre_jcc,
             apellido1        TYPE  zed_apellido_jcc,
             apellido2        TYPE  zed_apellido_jcc,
             email            TYPE  zed_email_jcc,
             fecha_nacimiento TYPE  zed_fechan,
             fecha_alta       TYPE  zed_fechaa_jcc,
           END OF ty_employees,

           BEGIN OF ty_compensa,
             estado_civil             TYPE string,
             discapacidad             TYPE string,
             codigo_territorio_fiscal TYPE string,
             codigo_pais              TYPE string,
             codigo_contrato          TYPE string,
           END OF ty_compensa,
           tt_compensa TYPE TABLE OF ty_compensa,

           BEGIN OF ty_mapeo_pais,
             pais TYPE I_Country-CountryThreeLetterISOCode,
           END OF ty_mapeo_pais.

    DATA: lt_employees TYPE TABLE OF zemp_javicc,
          it_employees TYPE TABLE OF zemp_javicc,
          ls_employees LIKE  lt_employees,
          gv_num type i.


    CONSTANTS: GV_NODTABLA TYPE STRING VALUE ' NO EXISTEN DATOS EN LA TABLA',
               GV_PAIS TYPE C LENGTH 3 VALUE 'DEU'.

    DATA: wa_compensa TYPE ty_compensa,
          lv_land1    TYPE I_Country-CountryThreeLetterISOCode.

    DATA: it_pais_mapea TYPE HASHED TABLE OF ty_mapeo_pais WITH UNIQUE KEY pais,
          wa_pais       TYPE ty_mapeo_pais.

*     Declarations
**************************
    DATA number1 TYPE i.
    DATA number2 TYPE i.
    DATA result  TYPE p LENGTH 8 DECIMALS 2.
    DATA op      TYPE c LENGTH 1.
    DATA output TYPE string.
* Input Values
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_LAB_08_INVOICE_JCC IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    registrar_empleados( out ).
    modificar_empleados( out ).
    borrar_empleados( out ).
    mostrar_empleados( out ).


**************************
    number1 = 123.
*Capítulo 2 : Aplicación de técnicas y conceptos básicos
*80 © Copyright. Reservados todos los derechos.
    number2 = 0.
    op      = '/'.
* Calculation
**************************
    CASE op.
      WHEN '+'.
        result = number1 + number2.
      WHEN '-'.
        result = number1 - number2.
      WHEN '*'.
        result = number1 * number2.
      WHEN '/'.
        TRY.
            result = number1 / number2.
          CATCH cx_sy_zerodivide.
            output = |Division by zero is not defined|.
        ENDTRY.
      WHEN OTHERS.
        output = |'{ op }' is not a valid operator!|.
    ENDCASE.
    IF output IS INITIAL.  "no error so far
      output = |{ number1 } { op } { number2 } = { result }|.
    ENDIF.
* Output
**************************
    out->write( output ).




    CASE 'FAMST'.
      WHEN '4'.
        wa_compensa-estado_civil = 0. " No especificado
      WHEN '0'.
        wa_compensa-estado_civil = 1. " Soltero / Soltera
      WHEN '1'.
        wa_compensa-estado_civil = 2. " Casado / Casada
      WHEN '2'.
        wa_compensa-estado_civil = 2. " Viudo / Viuda
      WHEN '3'.
        wa_compensa-estado_civil = 4. " Divorciado / DivorciadaA
      WHEN '5'.
        wa_compensa-estado_civil = 5. " Separado / Separada
      WHEN '9'.
        wa_compensa-estado_civil = 6. " Pareja de hecho
      WHEN '6'.
        wa_compensa-estado_civil = 6. " Pareja de hecho
      WHEN '7'.
        wa_compensa-estado_civil = 4. " Divorciado / Divorciada
      WHEN '8'.
        wa_compensa-estado_civil = 4. " Divorciado / Divorciada
      WHEN OTHERS.


    ENDCASE.

    wa_compensa-estado_civil  = 8.
    out->write( | estado civil { wa_compensa-estado_civil } | ).



    CASE 'FAMNU'.
      WHEN  '0'.
        wa_compensa-discapacidad = 0. " No especificado
      WHEN '1'.
        wa_compensa-discapacidad = 1. " Sin discapacidad
      WHEN 'A'.
        wa_compensa-discapacidad = 2. " Discapacidad mayor o igual a 33 y menor que 65
      WHEN 'A'.
        wa_compensa-discapacidad = 2. " Discapacidad mayor o igual a 33 y menor que 65
      WHEN '6'.
        wa_compensa-discapacidad = 3. " Discapacidad mayor o igual a 65
      WHEN OTHERS.
    ENDCASE.

    wa_compensa-discapacidad  = 'A'.
    out->write( |DISCAPACIDAD { wa_compensa-discapacidad } | ).


    CASE 'CODAU'.
      WHEN '99'.
        wa_compensa-codigo_territorio_fiscal = 1. " Común
      WHEN '2'.
        wa_compensa-codigo_territorio_fiscal = 3. " No residentes
      WHEN '3' .
        wa_compensa-codigo_territorio_fiscal = 3. " No residentes hay dos
      WHEN '48'.
        wa_compensa-codigo_territorio_fiscal = 5. " Vizcaya
      WHEN '31'.
        wa_compensa-codigo_territorio_fiscal = 6. " Navarra
      WHEN '01'.
        wa_compensa-codigo_territorio_fiscal = 7. " Álava
      WHEN '20'.
        wa_compensa-codigo_territorio_fiscal = 8. " Guipúzcoa
      WHEN '51'.
        wa_compensa-codigo_territorio_fiscal = 0.
      WHEN '52'.
        wa_compensa-codigo_territorio_fiscal = 0.
      WHEN  '53'.
        wa_compensa-codigo_territorio_fiscal = 0.
      WHEN OTHERS.
    ENDCASE.
    wa_compensa-codigo_territorio_fiscal  = 48.
    out->write( |codigo fiscal { wa_compensa-codigo_territorio_fiscal } | ).


    CASE 'INTCA3'.
      WHEN 'AFG'.
        wa_compensa-codigo_pais = 'AFG'. " Afghanistan
      WHEN 'ALA'.
        wa_compensa-codigo_pais = 'ALA'. " Islas Gland
      WHEN 'ALB'.
        wa_compensa-codigo_pais = 'ALB'. " Albania
      WHEN 'DEU'.
        wa_compensa-codigo_pais = 'DEU'. " Alemania
      WHEN OTHERS.
        CLEAR wa_compensa-codigo_pais.
    ENDCASE.

    wa_compensa-codigo_pais =  'AFG'.
    out->write( | CODIGO PAIS { wa_compensa-codigo_pais } | ).

        wa_pais-pais = 'ES'.

    IF wa_pais-pais IS INITIAL.
      out->write( | No se ha introducido ningun código de pais | ).
    ENDIF.

    SELECT SINGLE FROM I_Country FIELDS country WHERE CountryISOCode = @wa_pais-pais INTO @DATA(lv_pais).



    IF sy-subrc = 0.
      out->write( | EL CODIGO DE PAIS ES: { lv_pais  }| ).
    ELSE.
      out->write( | Pais no mapeado | ).
    ENDIF.




    CASE 'PESOC'.
      WHEN '100'.
        wa_compensa-codigo_contrato = 100. " Indefinido
      WHEN '109'.
        wa_compensa-codigo_contrato = 109. " Indefinido transformación
      WHEN '130'.
        wa_compensa-codigo_contrato = 130. " Indefinido Tiempo Completo Minusválidos
      WHEN OTHERS.
    ENDCASE.

    IF wa_compensa-codigo_contrato IS NOT INITIAL .
      out->write( | CODIGO CONTRATO { wa_compensa-codigo_contrato } | ).
    ELSE.
      out->write( | VALOR INTRODUCIDO ERRONEO | ).
    ENDIF.









  ENDMETHOD.


  METHOD registrar_empleados.

*    INSERT zemp_javicc FROM @( VALUE #( id = 1234
*                                        nombre = 'Javier'
*                                        apellido1 = 'Contreras'
*                                        apellido2 = 'Cano'
*                                        email = 'javier@gmail.com'
*                                        fecha_nacimiento = 20022026
*                                        fecha_alta = 2002268
*                                         ) ).
*    INSERT zemp_javicc FROM @( VALUE #(
*                                        id = 1235
*                                        nombre = 'Adelina'
*                                        apellido1 = 'Cano'
*                                        apellido2 = 'Cano'
*                                        email = 'adelina@gmail.com'
*                                        fecha_nacimiento = '18770220'
*                                        fecha_alta = '20260101'
*                                         ) ).
*
*    INSERT zemp_javicc FROM @( VALUE #(
*                                        id = 0022
*                                        nombre = 'Lucia'
*                                        apellido1 = 'Fernandez'
*                                        apellido2 = 'Gomez'
*                                        email = 'lucia@gmail.com'
*                                        fecha_nacimiento = '19870530'
*                                        fecha_alta = '20260101'
*    ) ).
*
*    INSERT zemp_javicc FROM @( VALUE #(
*id = 0065
*nombre = 'Manuel'
*apellido1 = 'Fernandez'
*apellido2 = 'Gomez'
*email = 'lucia@gmail.com'
*fecha_nacimiento = '19870530'
*fecha_alta = '20260101'
*pais = 'DEU'
*) ).


    IF sy-subrc = 0.
      out->write( | Empleado Insertado| ).
    ELSE.
      out->write( | Error al insertar el empleado| ).
    ENDIF.
  ENDMETHOD.


  METHOD modificar_empleados.
    MODIFY zemp_javicc FROM @( VALUE #( id = 1234
                                        nombre = 'Javier'
                                        apellido1 = 'Contreras'
                                        apellido2 = 'Contreras'
                                        email = 'javier@gmail.com'
                                        fecha_nacimiento = '19910625'
                                        fecha_alta = '20260115'
                                        pais = 'ALA'
                                     ) ).
    MODIFY zemp_javicc FROM @( VALUE #(
                                       id = 1235
                                       nombre = 'Adelina'
                                       apellido1 = 'Cano'
                                       apellido2 = 'Cano'
                                       email = 'adelina@gmail.com'
                                       fecha_nacimiento = '18770220'
                                       fecha_alta = '20260101'
                                       pais = 'ALB'
                                        ) ).

    MODIFY zemp_javicc FROM @( VALUE #(
                                        id = 00000001
                                        nombre = 'Francisco'
                                        apellido1 = 'Contreras'
                                        apellido2 = 'Contreras'
                                        email = 'francisco@gmail.com'
                                        fecha_nacimiento = '19910625'
                                        fecha_alta = '20260115'
                                        pais = 'ESP'
                                        ) ).



    IF sy-subrc = 0.
      out->write( | Empleado Modificado | ).
    ELSE.
      out->write( | Error al modificar el empleado| ).
    ENDIF.
  ENDMETHOD.


  METHOD mostrar_empleados.
    SELECT FROM zemp_javicc FIELDS nombre,apellido1,apellido2,email,pais  INTO TABLE @DATA(it_employees).


    IF it_employees IS NOT INITIAL.
       out->write( |{ 'NOMBRE' WIDTH = 22 }{ 'APELLIDO' WIDTH = 25 }{ 'APELLIDO2' WIDTH = 25 }{ 'EMAIL' WIDTH = 30 } { 'PAIS' WIDTH = 35 }| ).

      LOOP AT it_employees INTO  DATA(wa_employees2).
*         WHERE PAIS = gv_pais.
*        out->write( | NOMBRE { wa_employees2-nombre } | ).
*        out->write( | APELLIDO1 { wa_employees2-apellido1 } | ).
*        out->write( | APELLIDO2 { wa_employees2-apellido2 } | ).
*        out->write( | NOMBRE { wa_employees2-email } | ).
*        out->write( | NOMBRE { wa_employees2-pais } | ).
        ADD 1 to gv_num.
        out->write( | { wa_employees2-nombre   WIDTH = 22 } | &&
                    | { wa_employees2-apellido1  WIDTH = 25 } | &&
                    | { wa_employees2-apellido2  WIDTH = 25 }| &&
                    | { wa_employees2-email  WIDTH = 30 } | &&
                    | { wa_employees2-pais WIDTH = 35  }  | ).
      ENDLOOP.
    ELSE.
      out->write( gv_nodtabla ).
    ENDIF.
    out->write( | SE HAN MOSTRADO { gv_num } RESULTADOS DE LA TABLA| ).




  ENDMETHOD.


  METHOD borrar_empleados.
*    DELETE FROM zemp_javicc WHERE id = 0022.
*
*    IF sy-subrc = 0.
*      out->write( | Empleado eliminado | ).
*    ELSE.
*      out->write( | El empleado no existe | ).


*    ENDIF.






  ENDMETHOD.
ENDCLASS.
