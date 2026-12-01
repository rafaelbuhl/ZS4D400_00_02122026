CLASS zcl_d400_00_22itab_2 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.



  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_D400_00_22ITAB_2 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    DATA lt_demo_01 TYPE z00_t_demo_1.

    DATA lt_connection TYPE TABLE OF /dmo/connection WITH KEY carrier_id connection_id.
    DATA ls_connection LIKE LINE OF lt_connection.


    ls_connection = VALUE #( carrier_id = 'LH'
                             connection_id = '0400' ).

    APPEND ls_connection TO lt_connection.
    "Ohne Struktur
    APPEND VALUE #( carrier_id = 'LH'
                    connection_id = '0402' ) TO lt_connection.


    lt_connection = VALUE #( BASE lt_connection
                               ( carrier_id = 'LH' connection_id = '0400' )
                               ( carrier_id = 'LH' connection_id = '0402' )
                               ( carrier_id = 'AA' connection_id = '0017' )

                              ).
    "Variante 1.
    READ TABLE lt_connection INTO ls_connection WITH KEY carrier_id = 'AA' connection_id = '0017'.  "Immer nach AND verknüpft
    out->write( sy-tabix && ` ` && ls_connection-carrier_id && ` ` && ls_connection-connection_id  ).
    "Variante 2.

    IF line_exists( lt_connection[ carrier_id = 'LH'  connection_id = '0402'   ] ). "Immer nach AND verknüpft

     ls_connection = lt_connection[ carrier_id = 'LH'  connection_id = '0402'   ].
    ENDIF.
    DATA(lv_index) = line_index( lt_connection[ carrier_id = 'LH'  connection_id = '0402'   ] ).

    ls_connection = lt_connection[ carrier_id = 'LH'  connection_id = '0402'   ].
    out->write( ls_connection ).
    out->write( lv_index ).



    ls_connection-airport_from_id = 'AAA'.
    ls_connection-airport_to_id = 'BBB'.

    "Per Schlüssel.
    MODIFY TABLE lt_connection FROM ls_connection. "Suchmuster -> carrier_id = 'LH' and connection_id = '0402'


    ls_connection-carrier_id = 'BB'.
    ls_connection-connection_id = '9999'.

    "Per Index.
    MODIFY lt_connection FROM ls_connection INDEX 4 TRANSPORTING carrier_id connection_id.


    LOOP AT lt_connection INTO ls_connection.
      ls_connection-distance = 500.

      MODIFY lt_connection FROM ls_connection TRANSPORTING distance.


    ENDLOOP.




    out->write( lt_connection ).
************************************************************************
    TRY.
        ls_connection = lt_connection[ carrier_id = 'LH'  connection_id = '9999'   ].
      CATCH cx_root INTO DATA(lx_root).

        out->write( lx_root->get_text(  ) ).
    ENDTRY.

    ls_connection-carrier_id = 'AAA'.
    ls_connection = VALUE #( lt_connection[ carrier_id = 'LH'  connection_id = '9999'   ] OPTIONAL   ).
*    IF sy-subrc = 0.
*      out->write( ls_connection ).
*    ELSE.
*      out->write( 'Flugverbindung wurde nicht gefunden!' ).
*    ENDIF.


    IF ls_connection IS INITIAL.
      out->write( 'Flugverbindung wurde nicht gefunden!' ).
    ELSE.
      out->write( ls_connection ).

    ENDIF.



  ENDMETHOD.
ENDCLASS.
