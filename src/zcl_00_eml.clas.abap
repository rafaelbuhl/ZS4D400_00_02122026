CLASS zcl_00_eml DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_EML IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    DATA agencies_upd TYPE TABLE FOR UPDATE /DMO/I_AgencyTP.
    agencies_upd = VALUE #( ( AgencyID = '070000'  Name = 'Change Group 00' ) ).

    MODIFY ENTITIES OF /DMO/I_AgencyTP ENTITY /DMO/Agency
          UPDATE FIELDS ( Name ) WITH agencies_upd.

    COMMIT ENTITIES.

    out->write( 'Änderungen durchgeführt!'  ).


  ENDMETHOD.
ENDCLASS.
