CLASS zcl_d400_00_16select DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun .


  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_D400_00_16SELECT IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    DATA lv_airport_from TYPE /dmo/airport_from_id.
    DATA lv_airport_to TYPE /dmo/airport_to_id.
    DATA lv_carrier_id TYPE /dmo/carrier_id.
    lv_carrier_id = 'LH'.

    lv_airport_from = 'AAA'.
    lv_airport_to = 'BBB'.

    SELECT SINGLE FROM /dmo/connection FIELDS airport_from_id, airport_to_id
         WHERE carrier_id = @lv_carrier_id AND connection_id = '0400'
              INTO ( @lv_airport_from, @lv_airport_to ).
     if sy-subrc = 0.  "Erfolg
       out->write( lv_airport_from && `  ` && lv_airport_to  ).
       else.        "Kein Erfolg
       out->write( 'Die Flugverbindung wurde nicht gefunden!'  ).
     endif.



  ENDMETHOD.
ENDCLASS.
