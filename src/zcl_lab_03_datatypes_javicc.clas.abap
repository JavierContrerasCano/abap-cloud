CLASS zcl_lab_03_datatypes_javicc DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
    DATA: mv_char  TYPE c LENGTH 10 VALUE '12345',
          mv_num   TYPE i value 45789,
          mv_float TYPE f VALUE '123.45',
          mv_trunc TYPE i,
          mv_round TYPE i,
          mv_date_1 type d,
          mv_date_2 type d,
          mv_days type i,
          mv_time type t,
          mv_timestamp type utclong,
          number type i,
          number1 type i value 5,
          number2 type i value 10,
          result type  p length 10 decimals 8.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_LAB_03_DATATYPES_JAVICC IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    mv_char = mv_num.
    mv_char = 345678910.
    out->write( | Convertimos MV_CHAR  a numero entero { mv_char } | ).


    mv_float = '12345.45'.
    out->write( | Convertimos MV_CHAR  a numero entero { mv_float } | ).

    mv_trunc = mv_float.
    mv_trunc = mv_float + '0.5'.

    out->write( | Truncamos el valor  MV_TRUNC { mv_trunc } | ).

    DATA(MV_NEW) = 'ABAP'.
    out->write( | Declaramos la variable en linea { mv_new } | ).

    out->write( | Valor MV_CHAR antes de convertirlo en i  { mv_char } | ).


    if mv_char is not INITIAL.
    mv_num = conv i( mv_char ).
        out->write( | Convertimos MV_CHAR  a numero entero { mv_char } | ).
    ELSE.
            out->write( | no se ha podido realizar la conversion | ).

    ENDIF.

    out->write( | Convertimos MV_CHAR  a numero entero { mv_char } | ).
    out->write( | Convertimos MV_CHAR  a numero entero { mv_num } | ).

    mv_date_1 = '20260130'.
    mv_date_2 = '20260131'.
    mv_days = mv_date_1 - mv_date_2.
    out->write( |El numero de dias son { mv_days }| ).

    mv_timestamp = utclong_current(  ).

    out->write( | La hora  y el día actual es:  { mv_timestamp  } | ).

    mv_date_2 = sy-datum.
    mv_time = sy-uzeit.

    mv_date_1 = mv_date_2 - 2.
    mv_date_2 = sy-index.
    mv_date_2 = sy-datum.

    out->write( | Fecha del sistem:  { mv_date_2  } | ).
    out->write( | Hora del sistem:  { mv_time  } | ).
    out->write( | Fecha - 2 días:  { mv_date_1  } | ).
    out->write( | Fecha actual  { mv_date_2 } | ).

  DATA(output) = |{ number1 } / { number2 } = { result }|.

  out->write( | Resultado { output } |   ).



      out->write(  `-------------------------------` ).
    out->write(  `Example 2: With Abort Condition` ).
    out->write(  `-------------------------------` ).

    number = number1 * number2.

    " count backwards from number to c_number.
    DO 10 times.

      out->write( |{ sy-index }: Value of number: {  number }| ).
      number = number - 1.

      "abort condition
      IF number <= number1.
        EXIT.
      ENDIF.

    ENDDO.

  ENDMETHOD.
ENDCLASS.
