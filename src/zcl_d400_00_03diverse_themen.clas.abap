CLASS zcl_d400_00_03diverse_themen DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_D400_00_03DIVERSE_THEMEN IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


    DATA(lo_demo) = NEW lcl_demo(  ).

    lcl_demo=>gv_demo_01 = 'Demo-01'.
    lo_demo->gv_demo_01 = 'Demo-02'.



************************************************


    DATA lr_demo_01 TYPE REF TO data.
    DATA lr_demo_02 TYPE REF TO data.

    DATA lv_demo_1 TYPE string.

    lv_demo_1 = '/DMO/CARRIER'.
    lv_demo_1 = '/DMO/CONNECTION'.


*    data lt_demo_10 type table of (lv_demo_1).

    lv_demo_1 = 'Z00HOUSE'.
    CREATE DATA lr_demo_01 TYPE TABLE OF (lv_demo_1).
    SELECT FROM (lv_demo_1) FIELDS * INTO TABLE @lr_demo_01->*.

    lr_demo_02 = lr_demo_01.



    "...
    lv_demo_1 = '/DMO/CARRIER'.
    CREATE DATA lr_demo_01 TYPE TABLE OF (lv_demo_1).



    DATA lo_demo_01 TYPE REF TO lcl_demo.
    DATA lt_collection TYPE TABLE OF REF TO lcl_demo.


    TYPES: BEGIN OF  ty_demo_03,
             col1 TYPE c LENGTH 10,
             col2 TYPE c LENGTH 10,
             col3 TYPE REF TO lcl_demo,
           END OF  ty_demo_03.

    DATA lt_collection_1 TYPE TABLE OF ty_demo_03.
    DATA ls_collection_1 LIKE LINE OF lt_collection_1.



    lo_demo_01 = NEW #(  ).

    ls_collection_1-col1 = '001'.
    ls_collection_1-col2 = 'ABC'.
    ls_collection_1-col3 = lo_demo_01.

    APPEND ls_collection_1 TO lt_collection_1.


*******************************************************************


















*    create table zdemo_01 with column as char  "DDL ist nicht verfügbar



    DATA lv_number TYPE i.

    lv_number = 1000.



    DATA lt_connection TYPE TABLE OF /dmo/connection.
    DATA ls_connetion LIKE LINE OF lt_connection.

    DATA lv_demo_01 TYPE string VALUE '123'.
    DATA lv_demo_02 TYPE i.
    lv_demo_02 = lv_demo_01.

    CONCATENATE `678 ` lv_demo_01 INTO lv_demo_01. " `678 ` -> Stringliteral
    out->write( lv_demo_01 ).
    CLEAR lv_demo_01.
    lv_demo_01 = '123'. "Textliteral
    CONCATENATE '678 ' lv_demo_01 INTO lv_demo_01.
    out->write( lv_demo_01 ).


**********************************************************
    DATA lv_demo_03 TYPE string.

    lv_demo_03 = replace( val = 'Hello World'   "Demo 2
                          sub = 'World'         "Demo 3
                          with = 'Demo' ).

    out->write( lv_demo_03 ).

***********************************************************

    TYPES ty_demo_01 TYPE c LENGTH 20." with sematic value 'Postcode'

    DATA lv_demo_04 TYPE zdemo_00_1.
    TYPES ty_demo_02 TYPE zdemo_00_1.



*    ty_demo_02 = 'erere'.


    CONSTANTS cv_demo_01 TYPE string VALUE 'ABCD'.
    CONSTANTS cv_demo_02 TYPE string VALUE IS INITIAL.

    DATA gv_demo_05 TYPE p LENGTH 10 DECIMALS 2.

    gv_demo_05 = 123.
    gv_demo_05 = '123.45'.  "Textliteral
    gv_demo_05 = `123.45`.  "Zahlenliteral

****************************************************************
    DATA gv_demo_06 TYPE i VALUE 100.
    DATA gv_demo_07 TYPE i VALUE 200.

    gv_demo_06 = gv_demo_07 + gv_demo_06.


    out->write( `Result: ` && gv_demo_06 ).

*****************************************************************
    DATA(gv_demo_08) = `123456`.
    DATA(gv_demo_09) = '1234567'.
*****************************************************************

    DATA(gv_demo_10) = ipow( base = 4
                             exp = 5 ).

    out->write( `Result: ` && gv_demo_10 ).
*****************************************************************
    out->write( '----------------------------------------------------------' ).
    DATA(gv_demo_11) = 6 DIV 4.
    out->write( data = `Result: 6 div 4 = ` &&  gv_demo_11
                name = 'Banane' ).
    out->write( cl_abap_char_utilities=>newline ).
    gv_demo_11 = 6 DIV 5.
    out->write( `Result: 6 div 5 = ` && gv_demo_11 ).
    gv_demo_11 = 6 DIV 6.
    out->write( `Result: 6 div 6 = ` && gv_demo_11 ).
    gv_demo_11 = 6 DIV 7.
    out->write( `Result: 6 div 7 = ` && gv_demo_11 ).
    out->write( cl_abap_char_utilities=>newline ).
    gv_demo_11 = 9 / 5.
    out->write( `Result: 9 / 5 = ` && gv_demo_11 ).

    out->write( cl_abap_char_utilities=>newline ).
    gv_demo_11 = 9 DIV 5.
    out->write( `Result: 9 div 5 = ` && gv_demo_11 ).

    out->write( cl_abap_char_utilities=>newline ).
    gv_demo_11 = 4 MOD 3.
    out->write( `Result: 4 mod 3 = ` && gv_demo_11 ).

*    select from /dmo/carrier ...
    DATA lv_table TYPE string.
    lv_table = '/DMO/CARRIER'.

*    select from /dmo/carrier ...
*     select from (lv_table) ...
    lv_table = 'Z_RECHNER_00'.
*    call function 'Z_RECHNER_00'...
*    call function lv_table ...

    IF lv_number >= 1000.
      out->write( 'Demo' ).
      IF lv_number >= 5000.
        CASE lv_number.
          WHEN 5500.
            out->write( 'Ausgabe' ).
        ENDCASE.

      ELSE.

      ENDIF.
    ELSE.

    ENDIF.

***************************************************************
    DATA lv_demo_10 TYPE string VALUE 'ABC'.
    DATA lv_demo_11 TYPE string VALUE 'EFG'.
    DATA lv_result TYPE string.
    DATA lv_demo_12 TYPE i VALUE 100.

*     lv_result = lv_demo_10 & lv_demo_11. "Fehler
    lv_result = `ABC` & `EFG`  && lv_demo_01.  "Ok
    lv_result = 'ABC' & 'EFG'.  "Ok

    lv_result = lv_result && `ABC` & `EFG`.
    lv_result = lv_result && `ABC` & `EFG` && lv_demo_12.
    lv_demo_12 = lv_demo_12 + 1.
    lv_demo_12 += 1.
    lv_demo_12 *= 1.
    lv_demo_12 /= 1.
    lv_result = lv_result+1(3).  "Result BCE
    out->write( lv_result ).






  ENDMETHOD.
ENDCLASS.
