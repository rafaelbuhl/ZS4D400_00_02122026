CLASS zcl_d400_00_02interface DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_D400_00_02INTERFACE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA lt_connection TYPE TABLE OF /dmo/connection.
    DATA ls_connetion LIKE LINE OF lt_connection.
    ls_connetion-carrier_id = 'LH'.
    ls_connetion-connection_id = '0400'.
    ls_connetion-airport_from_id = 'FRA'.
    APPEND ls_connetion TO lt_connection.



    out->write( lt_connection ).

    out->write( 'Hello World!' ).
    out->write( 'Hello World-1!' ).
  ENDMETHOD.
ENDCLASS.
