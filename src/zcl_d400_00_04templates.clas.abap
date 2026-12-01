CLASS zcl_d400_00_04templates DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_D400_00_04TEMPLATES IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA lv_result TYPE string.
    DATA lv_demo_01 TYPE i VALUE 1000.

    lv_result = |Demo_01|.

    out->write( lv_result ).


    lv_result = |Demo_01 { lv_demo_01 + 1000 } Demo_02   |.

    out->write( lv_result ).


    out->write( |Demo_02 { lv_demo_01 + 2000 } Demo_03   |  ).

*****************************************************************
    DATA lv_demo_02 TYPE p LENGTH 3 DECIMALS 2.

    lv_demo_02 = '123.45-'.

    out->write( | { lv_demo_02 } | ).
    out->write( | { lv_demo_02 NUMBER = ENVIRONMENT SIGN = RIGHT } | ).

*****************************************************************
    DATA lv_demo_03 TYPE string VALUE '123456'.
    DATA lv_demo_04 TYPE string VALUE '789'.

    DATA(lv_demo_05) = lv_demo_03 && ` ` && lv_demo_04.

    out->write( | { lv_demo_05 } | ).


  ENDMETHOD.
ENDCLASS.
