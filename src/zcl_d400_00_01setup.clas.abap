CLASS zcl_d400_00_01setup DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
    METHODS banane.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_D400_00_01SETUP IMPLEMENTATION.


  METHOD banane.
*   out->write( 'Demo_1' ).
  ENDMETHOD.


  METHOD if_oo_adt_classrun~main.
    out->write( 'Demo_1' ).


*    select from /dmo/carrier

  ENDMETHOD.
ENDCLASS.
