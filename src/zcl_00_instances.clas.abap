CLASS zcl_00_instances DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_INSTANCES IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    DATA connection TYPE REF TO lcl_connection.            "Objektreferenz vom Typ lcl_connection
    DATA connections TYPE TABLE OF REF TO lcl_connection.  "Collection für Objekte vom Typ lcl_connection

    "Objekt-1
    connection = NEW #(  ). "oder  connection = new lcl_connection(  ) "Objekt erstellen
    connection->carrier_id = 'LH'.
    connection->connection_id = '0400'.
    APPEND connection TO connections. "Die Objektadresse in die Collection kopieren (Nicht das Objekt selbst!)!
*    connection->carrier_id = 'LH'.   "Ok
*    connection->connection_id = '0400'. "Ok


    "Objekt-2
    connection = NEW #(  ). "oder  connection = new lcl_connection(  ) "Objekt erstellen
    connection->carrier_id = 'AA'.
    connection->connection_id = '0017'.
    APPEND connection TO connections. "Die Objektadresse in die Collection kopieren (Nicht das Objekt selbst!)!

    "Objekt-3
    connection = NEW #(  ). "oder  connection = new lcl_connection(  ) "Objekt erstellen
    connection->carrier_id = 'SQ'.
    connection->connection_id = '0001'.
    APPEND connection TO connections. "Die Objektadresse in die Collection kopieren (Nicht das Objekt selbst!)!


    lcl_connection=>conn_counter = 3.


  ENDMETHOD.
ENDCLASS.
