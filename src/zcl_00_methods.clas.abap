CLASS zcl_00_methods DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_METHODS IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    DATA connection TYPE REF TO lcl_connection.            "Objektreferenz vom Typ lcl_connection
    DATA connections TYPE TABLE OF REF TO lcl_connection.  "Collection für Objekte vom Typ lcl_connection

    "Objekt-1
    connection = NEW #(  ). "oder  connection = new lcl_connection(  ) "Objekt erstellen

    TRY.
        connection->set_attributes(
          i_carrier_id    = 'LH'
          i_connection_id = '0400' ).
        APPEND connection TO connections. "Die Objektadresse in die Collection kopieren (Nicht das Objekt selbst!)!
      CATCH cx_abap_invalid_value.
        out->write( 'Fehler in der Methode!' ).
        CLEAR connection.
    ENDTRY.
*        connection->carrier_id = ''.

    "Objekt-2
    connection = NEW #(  ). "oder  connection = new lcl_connection(  ) "Objekt erstellen
    TRY.
        connection->set_attributes(
          i_carrier_id    = 'AA'
          i_connection_id = '0017' ).
        APPEND connection TO connections. "Die Objektadresse in die Collection kopieren (Nicht das Objekt selbst!)!
      CATCH cx_abap_invalid_value.
        out->write( 'Fehler in der Methode!' ).
        CLEAR connection.
    ENDTRY.


    "Objekt-3
    connection = NEW #(  ). "oder  connection = new lcl_connection(  ) "Objekt erstellen
    TRY.
        connection->set_attributes(
          i_carrier_id    = 'SQ'
          i_connection_id = '0001' ).
        APPEND connection TO connections. "Die Objektadresse in die Collection kopieren (Nicht das Objekt selbst!)!
      CATCH cx_abap_invalid_value.
        out->write( 'Fehler in der Methode!' ).
        CLEAR connection.
    ENDTRY.



    LOOP AT connections INTO connection.
      out->write( connection->get_output(  ) ).
    ENDLOOP.

    out->write( `Anzahl der Objekte: ` && lcl_connection=>conn_counter ). "Variante 1
*    out->write( `Anzahl der Objekte: ` && connection->conn_counter ).     "Variante 2


  ENDMETHOD.
ENDCLASS.
