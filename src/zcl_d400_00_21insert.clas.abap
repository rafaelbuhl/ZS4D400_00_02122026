CLASS zcl_d400_00_21insert DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_D400_00_21INSERT IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA houses TYPE STANDARD TABLE OF z00house WITH EMPTY KEY.

     houses = VALUE #(
      ( street = 'Hauptstraße 1'       post_code = '80331' city = 'München' )
      ( street = 'Bahnhofstraße 12'    post_code = '80335' city = 'München' )
      ( street = 'Leopoldstraße 45'    post_code = '80802' city = 'München' )
      ( street = 'Schillerstraße 7'    post_code = '70173' city = 'Stuttgart' )
      ( street = 'Königstraße 23'      post_code = '70173' city = 'Stuttgart' )
      ( street = 'Kaiserstraße 88'     post_code = '76133' city = 'Karlsruhe' )
      ( street = 'Zeil 101'            post_code = '60313' city = 'Frankfurt' )
      ( street = 'Berger Straße 54'    post_code = '60316' city = 'Frankfurt' )
      ( street = 'Domstraße 3'         post_code = '50668' city = 'Köln' )
      ( street = 'Aachener Straße 210' post_code = '50931' city = 'Köln' )
      ( street = 'Königsallee 18'      post_code = '40212' city = 'Düsseldorf' )
      ( street = 'Reeperbahn 36'       post_code = '20359' city = 'Hamburg' )
      ( street = 'Mönckebergstraße 9'  post_code = '20095' city = 'Hamburg' )
      ( street = 'Unter den Linden 77' post_code = '10117' city = 'Berlin' )
      ( street = 'Kurfürstendamm 231'  post_code = '10719' city = 'Berlin' )
      ( street = 'Prenzlauer Allee 44' post_code = '10405' city = 'Berlin' )
      ( street = 'Prager Straße 15'    post_code = '01069' city = 'Dresden' )
      ( street = 'Grimmaische Straße 2' post_code = '04109' city = 'Leipzig' )
      ( street = 'Obere Königstraße 5' post_code = '96052' city = 'Bamberg' )
      ( street = 'Ludwigsplatz 14'     post_code = '93047' city = 'Regensburg' ) ).

    "Schlüssel fortlaufend vergeben und Zieltabelle aufbauen
    LOOP AT houses INTO DATA(address).
      address-house_id = |{ sy-tabix WIDTH = 4 ALIGN = RIGHT PAD = '0' }|.
      MODIFY houses FROM address.
    ENDLOOP.

    "Alte Testdaten entfernen, damit das Programm wiederholbar ist
    DELETE FROM z00house.

    INSERT z00house FROM TABLE @houses.

    IF sy-subrc = 0.
      COMMIT WORK.
      out->write( |{ lines( houses ) } Datensätze wurden angelegt.| ).

      SELECT FROM z00house
             FIELDS house_id, street, post_code, city
             ORDER BY house_id
             INTO TABLE @DATA(check).
      out->write( check ).

    ELSE.
      ROLLBACK WORK.
      out->write( 'Fehler beim Einfügen der Datensätze!' ).
    ENDIF.

  ENDMETHOD.
ENDCLASS.
