CLASS zcl_lab_06_invoice_jcc DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
*    METHODS ejercicio1 IMPORTING ir_out TYPE REF TO if_oo_adt_classrun_out.
    INTERFACES if_oo_adt_classrun.
    DATA: lv_sale        TYPE string VALUE 'Purchase Completed',
          lv_sale_status TYPE string VALUE 'Invoice',
          lv_result      TYPE string VALUE 'Sap-Abap-32-PE',
          lv_status      TYPE string VALUE 'Invoice generated successfully  ',
          lv_count       TYPE i,
          lv_request     TYPE string VALUE 'SAP-ABAP-32-PE',
          lv_regex       TYPE string VALUE ' ^[_a-z0-9-]+(\.[_a-z0-9-]+)*@[a-z0-9-]+(\.[a-z0-9-]+)*(\.[a-z]{2,4})$',
          lv_email       TYPE string VALUE 'javiercontrerascano1991@gmail.com',
          lv_idcustome   TYPE string VALUE '0000012345',
          lv_format      TYPE string VALUE 'Send payment data via Internet'.


  PROTECTED SECTION.
  PRIVATE SECTION.
*    DATA:mv_sale        TYPE string,
*          mv_sale_status TYPE string.


ENDCLASS.



CLASS ZCL_LAB_06_INVOICE_JCC IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

****** EJERCICIO 1 **************************************************
    OVERLAY lv_sale WITH lv_sale_status.
    out->write( lv_sale ).
**********************************************************************
**    me->mv_sale = 'Purchase Completed'.
**    me->mv_sale_status = ' Invoice '.
**
**    OVERLAY me->mv_sale WITH me->mv_sale_status.
**    ir_out->write( |{ me->mv_sale }| ).
**    out->write( | { me->mv_sale }| ).



******* EJERCICIO 2

    out->write( lv_result ).
    lv_result = substring( val = lv_result off = 9 len = 5 ).
    out->write( | Obtener la cadena de caracteres desde la posición 9 hasta la 14 { lv_result } | ).


*********** EJERCICIO 3

    FIND 'gen' IN lv_status MATCH OFFSET lv_count.
    lv_count = find( val = lv_status sub = 'gen' ).
    out->write( | POSICION "GEN" { lv_count }| ).

    lv_count = count( val = to_lower( lv_status ) sub = 'A' ).
    out->write( | Contamos las que hay con 'A' { lv_count } | ).




*********** EJERCICIO 4

    REPLACE ALL OCCURRENCES OF '-' IN lv_request WITH '/'.
    out->write(  | REEMPLAZAMOS '-' POR '/' { lv_request }| ).

********** EJERCICIO 5

    FIND REGEX lv_regex IN lv_email MATCH OFFSET lv_count.
    IF lv_count >= 0.
      out->write( | Email valido { lv_email }| ).
    ELSE.
      out->write( | Email Invalido  { lv_email } | ).
    ENDIF.


*******************EJERCICIO 6
    lv_regex = '0'.
    lv_idcustome = replace( val = lv_idcustome pcre = lv_regex with = '' ).
    out->write( lv_idcustome ).


*************EJERCICIO 7
    lv_idcustome = repeat( val = lv_idcustome occ = 3 ).
    out->write( | REPETIR 3 VECES LA VARIABLE { lv_idcustome } | ).

    CLEAR lv_idcustome.

    DO 3 TIMES.
      out->write( | REPETIR 3 VECES LA VARIABLE { lv_idcustome } | ).
    ENDDO.


*********EJERCICIO 8

    lv_format = escape( val = lv_format format = cl_abap_format=>e_url_full ).
    out->write( | VALOR DE LA VARIABLE EN FORMATO URL { lv_format }| ).
    CLEAR LV_FORMAT.
    LV_FORMAT = 'Send payment data via Internet'.
    lv_format = escape( val = lv_format format = cl_abap_format=>e_json_string ).
    out->write( | VALOR DE LA VARIABLE EN FORMATO STRING { lv_format }| ).
    CLEAR LV_FORMAT.
    LV_FORMAT = 'Send payment data via Internet'.
    lv_format = escape( val = lv_format format = cl_abap_format=>e_string_tpl ).
    out->write( | VALOR DE LA VARIABLE EN FORMATO TPL { lv_format }| ).




**
**  METHOD ejercicio1.
**    DATA: out TYPE REF TO object.
**    me->mv_sale = 'Purchase Completed'.
**    me->mv_sale_status = ' Invoice '.
**
**    OVERLAY me->mv_sale WITH me->mv_sale_status.
**    ir_out->write( | METODO EJERCICIO 1 { me->mv_sale_status } | ).
**    out->write( | { me->mv_sale }| ).
**
**  ENDMETHOD.




  ENDMETHOD.
ENDCLASS.
