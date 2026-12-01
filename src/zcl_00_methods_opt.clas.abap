CLASS zcl_00_methods_opt DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_METHODS_OPT IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA lt_demo_01 TYPE TABLE OF i.

    DATA connection TYPE REF TO lcl_connection.            "Objektreferenz vom Typ lcl_connection
    DATA connections TYPE TABLE OF REF TO lcl_connection.  "Collection für Objekte vom Typ lcl_connection


    " select * from...    "Variante 1 (alt)

    SELECT FROM /dmo/connection FIELDS *  INTO @DATA(ls_connection).


      connection = NEW #(  ). "oder  connection = new lcl_connection(  ) "Objekt erstellen
      TRY.
          connection->set_attributes(
            i_carrier_id    = ls_connection-carrier_id
            i_connection_id = ls_connection-connection_id ).
          APPEND connection TO connections. "Die Objektadresse in die Collection kopieren (Nicht das Objekt selbst!)!
        CATCH cx_abap_invalid_value.
          out->write( 'Fehler in der Methode!' ).
          CLEAR connection.
      ENDTRY.

    ENDSELECT.



    LOOP AT connections INTO connection WHERE table_line->carrier_id = 'LH'.
      out->write( connection->get_output(  ) ).
    ENDLOOP.

    out->write( `Anzahl der Objekte: ` && lcl_connection=>conn_counter ). "Variante 1
*    out->write( `Anzahl der Objekte: ` && connection->conn_counter ).     "Variante 2


  ENDMETHOD.
ENDCLASS.
