CLASS zcl_d400_00_06do_endo DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_D400_00_06DO_ENDO IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DO 10 TIMES.

      out->write( `Ausgabe ` && sy-index ).

    ENDDO.

    out->write( '--------------------------------------' ).

    DATA lt_itab TYPE TABLE OF i.
    APPEND 1000 TO lt_itab.
    APPEND 2000 TO lt_itab.
    APPEND 3000 TO lt_itab.
    APPEND 4000 TO lt_itab.


    LOOP AT lt_itab INTO DATA(lv_itab).
      DATA(demo_01) = 123.
      demo_01 = sy-tabix.

*      out->write( lv_itab && ` ` && sy-tabix ).
      out->write( lv_itab && ` ` && sy-tabix ).
    ENDLOOP.

    lv_itab = 499.

    demo_01 = 4000.


**************************************************************************

    LOOP AT lt_itab ASSIGNING FIELD-SYMBOL(<fs>).

      demo_01 = sy-tabix.

*      out->write( lv_itab && ` ` && sy-tabix ).
      out->write( <fs> && ` ` && sy-tabix ).
    ENDLOOP.







  ENDMETHOD.
ENDCLASS.
