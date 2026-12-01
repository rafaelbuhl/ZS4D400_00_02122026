CLASS zcl_d400_00_09class_2 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_D400_00_09CLASS_2 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    DATA connection TYPE REF TO lcl_connection.            "Objektreferenz vom Typ lcl_connection
    DATA connections TYPE TABLE OF REF TO lcl_connection.  "Collection für Objekte vom Typ lcl_connection


    "Objekt-1
    connection = NEW #(  ). "oder  connection = new lcl_connection(  ) "Objekt erstellen
*    connection->carrier_id = 'LH'.
*    connection->connection_id = '0400'.

    TRY.
        connection->set_attributes(
       i_carrier_id = 'LH'
       i_connection = '0400' ).
      CATCH cx_abap_invalid_value.

        out->write( 'Ungültige Werte!' ).
    ENDTRY.


    APPEND connection TO connections. "Die Objektadresse in die Collection kopieren (Nicht das Objekt selbst!)!


    "Objekt-2
    connection = NEW #(  ). "oder  connection = new lcl_connection(  ) "Objekt erstellen
    TRY.
        connection->set_attributes(
          i_carrier_id = 'AA'
          i_connection = '0000' ).
      CATCH cx_abap_invalid_value.

        out->write( 'Ungültige Werte!' ).
    ENDTRY.


*    connection->carrier_id = 'AA'.
*    connection->connection_id = '0017'.
    APPEND connection TO connections. "Die Objektadresse in die Collection kopieren (Nicht das Objekt selbst!)!

    "Objekt-3
    connection = NEW #(  ). "oder  connection = new lcl_connection(  ) "Objekt erstellen
    TRY.
        connection->set_attributes(
          i_carrier_id = 'SQ'
          i_connection = '0001' ).
      CATCH cx_abap_invalid_value.

        out->write( 'Ungültige Werte!' ).

      CATCH cx_root.
        out->write( 'Unbekannter Fehler!' ).
    ENDTRY.

    APPEND connection TO connections. "Die Objektadresse in die Collection kopieren (Nicht das Objekt selbst!)!


*    lcl_connection=>conn_counter = 3.


    LOOP AT connections INTO connection.

      connection->get_attributes(
        EXPORTING out = out    "Datenfluss <-
        IMPORTING
          e_carrier_id = DATA(lv_carrid) "Datenfluss ->
          e_connection = DATA(lv_connid) "Datenfluss ->
      ).

      out->write( lv_carrid && ` ` && lv_connid  ).
    ENDLOOP.
***************************************************************
    DATA(lo_class_3) = NEW zcl_d400_00_10class_3(  ).

    DATA(lv_result) = lo_class_3->summe(
                        i_zahl1 = 100
                        i_zahl2 = 200 ).

    out->write( `Summe ` && lv_result ).



  ENDMETHOD.
ENDCLASS.
