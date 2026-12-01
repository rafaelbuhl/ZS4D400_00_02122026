CLASS zcl_00_house DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_HOUSE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


    lcl_house=>set_houses( ).
    out->write( lcl_house=>get_houses(  ) ).

  ENDMETHOD.
ENDCLASS.
