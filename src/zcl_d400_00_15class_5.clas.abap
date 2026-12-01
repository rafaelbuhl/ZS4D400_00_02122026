CLASS zcl_d400_00_15class_5 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun .


  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_D400_00_15CLASS_5 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    lcl_demo_01=>gv_demo_01 = 'AAA'.


    DATA lt_collection TYPE TABLE OF REF TO lcl_demo_01.

    lcl_demo_01=>gv_demo_01 = 'AAAAA'.
    DATA(lo_demo_01) = NEW lcl_demo_01( iv_demo_01 = 100 iv_demo_02 = 200 ).
    APPEND lo_demo_01 TO lt_collection.
    lo_demo_01 = NEW lcl_demo_01( iv_demo_01 = 200  iv_demo_02 = 300 ).
    APPEND lo_demo_01 TO lt_collection.

    lo_demo_01 = NEW lcl_demo_01( ).
    APPEND lo_demo_01 TO lt_collection.

    lo_demo_01 = NEW lcl_demo_01( ).
    APPEND lo_demo_01 TO lt_collection.

*    lo_demo_01->constructor(  ).


    DO 100 TIMES.
      lo_demo_01 = NEW lcl_demo_01( ).
      APPEND lo_demo_01 TO lt_collection.
    ENDDO.
*    read table lt_collection into data(lo_result) with key  table_line->lo_demo_01 = '#0:112'.  "Fehler


    lo_demo_01->meth_01(
      EXPORTING
        iv_demo_01 = 100
        iv_demo_02 = 200
      IMPORTING
        ev_demo_03 = DATA(lv_result) ).

    lo_demo_01->meth_02(  iv_demo_01 = 100 ).           "Variante 1
    lo_demo_01->meth_02(  EXPORTING iv_demo_01 = 100 ). "Variante 2
    lo_demo_01->meth_02( 100 ).                         "Variante 3


  ENDMETHOD.
ENDCLASS.
