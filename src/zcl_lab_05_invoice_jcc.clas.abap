CLASS zcl_lab_05_invoice_jcc DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
    DATA: mv_exercise         TYPE n LENGTH 4,
          mv_invoice          TYPE n LENGTH 8,
          mv_invoice_code     TYPE string,
          mv_case1            TYPE string VALUE '***ABAP*Cloud***',
          mv_case             TYPE string VALUE 'Sales invoice with           status in process',
          mv_data             TYPE string VALUE '0001111111;LOGALIGROUP;2024',
          mv_id_customer      TYPE string,
          mv_customer         TYPE string,
          mv_year             TYPE string,
          mv_invoice_num      TYPE string VALUE '2015ABCD',
          mv_response         TYPE string VALUE 'Generating Invoice',
          mv_count            TYPE i,
          mv_traslate_invoice TYPE string VALUE ' Report the issuance of this invoice '.

    DATA: lt_itab TYPE STANDARD TABLE OF string,
          ls_itab LIKE lt_itab.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_LAB_05_INVOICE_JCC IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*********EJERCICIO 1 CONCATENACIÓN
    mv_exercise = 4586.
    mv_invoice = 12345678.

    CONCATENATE mv_exercise mv_invoice INTO DATA(concatenado) SEPARATED BY '/'.
    out->write( | CONCATENACIÓN DE DOS VARIABLES { concatenado } | ).

********EJERCICIO 2 CONCATENACIÓN LINEAS A TABLAS

*
*    SELECT FROM /dmo/airport FIELDS name INTO @data(lt_itab).
*    DATA(lv_string) = concat_lines_of( table = lt_itab sep = ` ` ).
*
*    out->write( ls_itab ).

******** EJERECICIO 3

    out->write( mv_case ).

    CONDENSE mv_case.
    out->write( mv_case ).

    mv_case1 = condense( val = mv_case1 del = ' * ' ).

    out->write( mv_case1 ).

******** EJERCICIO 4

    SPLIT mv_data AT ';' INTO DATA(lv_word1)
                              DATA(lv_word2)
                              DATA(lv_word3).


    out->write( lv_word1 ).
    out->write( lv_word2 ).
    out->write( lv_word3 ).

******* EJERCICIO 5

    SHIFT mv_invoice_num LEFT DELETING LEADING '20'.
    SHIFT mv_invoice_num RIGHT DELETING TRAILING 'CD'.

    out->write( mv_invoice_num ).

    mv_invoice_num = shift_left( val = mv_invoice_num places = 2 ).
    mv_invoice_num = shift_right( val = mv_invoice_num places = 2 ).

    out->write( mv_invoice_num ).

******* EJERCICIO 6
    mv_count = strlen( mv_response ).
    out->write( mv_count ).
    mv_count = numofchar( mv_response ).
    out->write( mv_count ).

******** EJERCICIO 7
    mv_traslate_invoice = to_upper( mv_traslate_invoice ).
    out->write( mv_traslate_invoice ).

    mv_traslate_invoice = to_lower( mv_traslate_invoice ).
    out->write( mv_traslate_invoice ).


    TRANSLATE mv_traslate_invoice TO UPPER CASE.
    out->write( mv_traslate_invoice ).

    TRANSLATE mv_traslate_invoice TO LOWER CASE.
    out->write( mv_traslate_invoice ).


******** EJERCICIO 8
mv_traslate_invoice = insert( val = mv_traslate_invoice  sub = 'to client' ).
    out->write( mv_traslate_invoice ).









  ENDMETHOD.
ENDCLASS.
