CLASS zcl_lab_07_invoice_jcc DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.


    DATA: lv_conditional TYPE i VALUE 8,
          lv_string      TYPE string VALUE 'SAP',
          lv_counter     TYPE i,
          lv_string_2    TYPE string,
          lv_time        TYPE t,
          lv_counter2    TYPE i,
          lt_employees   TYPE STANDARD TABLE OF /dmo/airport,
          lv_exception   TYPE f.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_LAB_07_INVOICE_JCC IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

***************EJERCICIO 1


    IF lv_conditional = 7.
      out->write( | EL NUMERO ES: { lv_conditional } LA OPERACION ES CORRECTA| ).
    ELSE.
      out->write( | EL NUMERO NO ES DISTINTO A 7, EL NUMERO INTRODUCIDO ES:  { lv_conditional }| ).
    ENDIF.

***************** EJERCICIO 2


    CASE lv_string.
      WHEN 'LOGALI'.
        out->write( | EL VALOR ES ACADEMIA | ).
      WHEN 'SAP'.
        out->write( | EL VALOR ES ENTERPRISE SOFTWARE| ).
      WHEN OTHERS.
        out->write( | UNKNOWN| ).
    ENDCASE.

************ EJERCICIO 3

    DO 10 TIMES.
      lv_counter = lv_counter + 1 .
      out->write( lv_counter ).
    ENDDO.


********* EJERCICIO 4
    lv_counter = 0.
    DO 10 TIMES.
      lv_counter = lv_counter + 1 .
      CHECK lv_counter LE 7.
      out->write( lv_counter ).
    ENDDO.

********EJERCICIO 7
    lv_time = cl_abap_context_info=>get_system_time(  ).
    DATA(lv_format) = COND string(
      WHEN lv_time LT '120000' THEN |{ lv_time } AM|
      WHEN lv_time GT '120000' THEN |{ lv_time } PM|
      WHEN lv_time EQ '120000' THEN |{ lv_time } HIGH NOON|
    ) .

    out->write( lv_format ).

******** EJERCICIO 8

    lv_counter2 = 0.
    WHILE lv_counter2 LT 20.
      lv_counter2  = lv_counter2 + 1.
      IF lv_counter2 = 5.
        CONTINUE.
      ENDIF.
      out->write( lv_counter2 ).
    ENDWHILE.

********* EJERCICIO 9


    SELECT * FROM /dmo/airport INTO TABLE @DATA(lt_emnployees).

    LOOP AT lt_employees INTO DATA(ls_employees).
*      out->write( | Ciudad: { ls_employees-name } | ).
       out->write( EXPORTING data = lt_employees name = 'Output title' ).
    ENDLOOP.



*********** EJERCICIO 10
    lv_exception = 5.
    lv_counter = 5.

    DO 5 TIMES.
      TRY.
          lv_counter = lv_counter + 1.
          lv_exception = lv_exception / lv_counter.
          out->write( lv_exception ).
        CATCH cx_sy_zerodivide INTO DATA(lv_exc).
          out->write( | Error  { lv_exc->get_text(  ) } | ).
      ENDTRY.
    ENDDO.






















  ENDMETHOD.
ENDCLASS.
