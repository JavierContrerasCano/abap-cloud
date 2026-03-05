CLASS zcl_lab_04_message_javicc DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
    METHODS display_test.

    DATA: lv_text         TYPE string,
          lv_order_status TYPE string VALUE 'Purchase Completed Successfully.',
          lv_string       TYPE string VALUE 'Purchase Completed Successfully.',
          lv_char_number  TYPE i,
          lv_pattern      TYPE string VALUE '\d{3}-\d{3}-\d{4}',
          lv_pattern2     TYPE string VALUE '\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b',
          lv_phone        TYPE string VALUE '610-254-4542',
          lv_email        TYPE STRING VALUE 'javierc00437@gmail.com'.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_LAB_04_MESSAGE_JAVICC IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    out->write( TEXT-001 ).
    lv_order_status = strlen( lv_order_status ).
    out->write( lv_order_status ).

    lv_order_status = numofchar( lv_order_status ).
    out->write( lv_order_status ).

    lv_char_number = count( val = lv_order_status sub = 'A' case = abap_false ).
    out->write( lv_char_number ).

    lv_char_number = find( val = lv_order_status sub = 'Exit' ).
    out->write( lv_char_number ).

* EJERCICIO 3

    out->write( | MAYUSCULAS = { to_upper( lv_string ) } | ).
    out->write( | MINISCULAS = { to_lower( lv_string ) } | ).
    out->write( | MAYUSCULAS y MINUSCULAS = { to_mixed( lv_string ) } | ).
    out->write( | DESPLAZAR LOS 9 PRIMEROS CARACTERES = { shift_left( val = lv_string  places = 9 ) } | ).
    out->write( | EXTRAER LA PALABRA "COMPLETED" = { substring_before( val = lv_string sub = 'Completed' ) } | ).
    out->write( | REVERTIR EL ORDEN  = { reverse( lv_string  ) } | ).

* EJERCICIO 4
    IF contains( val = lv_phone pcre = lv_pattern ).
      out->write( | El texto contiene un teléfono | ).
    ELSE.
      out->write( | El texto no contiene un teléfono | ).
    ENDIF.

* EJERCICIO 5
    IF contains( val = lv_email pcre = lv_pattern2 ).
      out->write( | El texto contiene un email | ).
    ELSE.
      out->write( | El texto no contiene ningún email | ).
    ENDIF.















  ENDMETHOD.


  METHOD display_test.

  ENDMETHOD.
ENDCLASS.
