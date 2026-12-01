CLASS zcl_00_constructor DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_CONSTRUCTOR IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    DATA connection TYPE REF TO lcl_connection.            "Objektreferenz vom Typ lcl_connection
    DATA connections TYPE TABLE OF REF TO lcl_connection.  "Collection für Objekte vom Typ lcl_connection

    "Objekt-1
    TRY.
        connection = NEW #(
      i_carrier_id    = 'LH'
      i_connection_id = '0400' ).
        APPEND connection TO connections.
      CATCH cx_abap_invalid_value.
        out->write( 'Fehler im Konstruktor!' ).
    ENDTRY.


    "Objekt-2
    TRY.
        connection = NEW lcl_connection(
          i_carrier_id    = 'AA'
          i_connection_id = '0017' ).
        APPEND connection TO connections. "Die Objektadresse in die Collection kopieren (Nicht das Objekt selbst!)!
      CATCH cx_abap_invalid_value.
        out->write( 'Fehler im Konstruktor!' ).
    ENDTRY.

    "Objekt-2
    TRY.
        connection = NEW lcl_connection(
          i_carrier_id    = 'QS'
          i_connection_id = '0001' ).
        APPEND connection TO connections. "Die Objektadresse in die Collection kopieren (Nicht das Objekt selbst!)!
      CATCH cx_abap_invalid_value.
        out->write( 'Fehler im Konstruktor!' ).
    ENDTRY.




    LOOP AT connections INTO connection.
      out->write( connection->get_output(  ) ).
    ENDLOOP.
    out->write( cl_abap_char_utilities=>cr_lf ).
    out->write( `Anzahl der Objekte: ` && lcl_connection=>conn_counter ). "Variante 1
*    out->write( `Anzahl der Objekte: ` && connection->conn_counter ).     "Variante 2


  ENDMETHOD.
ENDCLASS.
