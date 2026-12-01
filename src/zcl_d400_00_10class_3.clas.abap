CLASS zcl_d400_00_10class_3 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .

    METHODS summe IMPORTING i_zahl1         TYPE i
                            i_zahl2         TYPE i
                  RETURNING VALUE(r_result) TYPE i.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_D400_00_10CLASS_3 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    DATA(lo_compute) = NEW lcl_compute( ).

    DATA lv_demo_1 TYPE i VALUE 1000.


    DATA(result1) = lo_compute->summe(
                      EXPORTING
                        i_zahl1   = 101
                        i_zahl2   = 102 ).


    DATA(lv_result) = lv_demo_1 + lo_compute->summe(
                                    i_zahl1 = 100
                                    i_zahl2 = 200 )   + result1.



    out->write( lv_result + lo_compute->summe( i_zahl1 = 1000  i_zahl2 = 2000 ) ).




  ENDMETHOD.


  METHOD summe.

    DATA(lo_compute) = NEW lcl_compute( ).
    r_result =      lo_compute->summe(
                      EXPORTING
                        i_zahl1   = i_zahl1
                        i_zahl2   = i_zahl2 ).

  ENDMETHOD.
ENDCLASS.
