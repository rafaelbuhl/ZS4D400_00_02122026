CLASS zcl_d400_00_08class_1 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .




  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_D400_00_08CLASS_1 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    DATA lo_demo_01 TYPE REF TO lcl_1.
    DATA lo_demo_02 TYPE REF TO lcl_2.
    DATA lo_demo_03 TYPE REF TO lcl_banane.



    DATA lo_object TYPE REF TO object.
*       lo_object->



    DATA lt_collection TYPE TABLE OF REF TO object.

    lo_demo_01 = NEW #(  ).
    lo_demo_02 = NEW #(  ).
    lo_demo_03 = NEW #(  ).

    APPEND lo_demo_01 TO lt_collection. "Up Cast
    APPEND lo_demo_02 TO lt_collection.
    APPEND lo_demo_03 TO lt_collection.







  ENDMETHOD.
ENDCLASS.
