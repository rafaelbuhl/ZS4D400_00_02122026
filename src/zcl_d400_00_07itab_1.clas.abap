CLASS zcl_d400_00_07itab_1 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

    METHODS demo_01 IMPORTING banane TYPE REF TO if_oo_adt_classrun_out .
    METHODS demo_02 IMPORTING out TYPE REF TO if_oo_adt_classrun_out.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_D400_00_07ITAB_1 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    DATA lt_demo_01 TYPE TABLE OF i.
    DATA lv_number TYPE i.

    APPEND 1000 TO lt_demo_01.
    APPEND 2000 TO lt_demo_01.
    APPEND 3000 TO lt_demo_01.
    APPEND 4000 TO lt_demo_01.

    LOOP AT lt_demo_01 INTO lv_number.
      DATA(lv_index) = sy-tabix.
      out->write( lv_index ).
    ENDLOOP.

    lv_number = lt_demo_01[ 3 ].

    out->write( `Result: ` && lv_number  ).

    lt_demo_01[ 2 ] = 500.
*    lt_demo_01[ 5 ] = 5000. "Fehler Append ist nicht möglich

*    lt_demo_01 = VALUE #( ( 100    )    ).

    out->write( '-----------------------------------------------' ).
    out->write( lt_demo_01 ).



    CLEAR lt_demo_01.






******************************************************
    DATA lt_demo_02 TYPE z00_t_demo.
    DATA ls_demo_02 LIKE LINE OF lt_demo_02.

    ls_demo_02-carrier_id = 'LH'.
    ls_demo_02-name  = 'Lufthansa'.

    APPEND ls_demo_02 TO lt_demo_02.

    ls_demo_02-carrier_id = 'AA'.
    ls_demo_02-name  = 'American Airlines'.

    APPEND ls_demo_02 TO lt_demo_02.

    lt_demo_02[ 2 ]-currency_code = 'EUR'.


    out->write( '-----------------------------------------------' ).
    out->write( lt_demo_02 ).


    DATA lt_demo_03 TYPE STANDARD TABLE OF /dmo/connection
        WITH NON-UNIQUE KEY carrier_id connection_id.
*        WITH UNIQUE SORTED KEY key_demo_1  COMPONENTS distance
*        WITH NON-UNIQUE SORTED KEY key_demo_2  COMPONENTS departure_time
*        WITH UNIQUE HASHED KEY key_demo_3 COMPONENTS airport_from_id .

    DATA ls_demo_03 LIKE LINE OF  lt_demo_03.

    ls_demo_03-carrier_id = 'LH'.
    ls_demo_03-connection_id = '0400'.
    APPEND ls_demo_03 TO lt_demo_03.


    lt_demo_03 = VALUE #(
  ( client = '' carrier_id = 'U1' connection_id = '0000' airport_from_id = 'SFO' airport_to_id = '' departure_time =
  '000000' arrival_time = '000000' distance = '0' distance_unit = '' )
  ( client = '' carrier_id = 'U2' connection_id = '0000' airport_from_id = 'SFO' airport_to_id = '' departure_time =
  '000000' arrival_time = '000000' distance = '0' distance_unit = '' )
  ( client = '' carrier_id = 'U3' connection_id = '0000' airport_from_id = 'SFO' airport_to_id = '' departure_time =
  '000000' arrival_time = '000000' distance = '0' distance_unit = '' )
                        ).




    me->demo_01( banane = out ). "Variante 1
    demo_01( out  ).             "Variante 2

  ENDMETHOD.


  METHOD demo_01.
    DATA gv_demo_01 TYPE i VALUE 1000.
    banane->write( gv_demo_01 ).

  ENDMETHOD.


  METHOD demo_02.
    DATA gv_demo_02 TYPE i VALUE 2000.
    out->write( gv_demo_02   ).

  ENDMETHOD.
ENDCLASS.
