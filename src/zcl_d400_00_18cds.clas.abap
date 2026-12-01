CLASS zcl_d400_00_18cds DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun .


  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_D400_00_18CDS IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA ls_demo_01 TYPE /DMO/I_Connection.
    DATA ls_demo_02 TYPE z00_i_connection.





    SELECT SINGLE FROM /DMO/I_Connection FIELDS AirlineID, \_Airline-Name AS AirlineName,
                                           \_Airline\_Currency-CurrencyISOCode,
                                         DepartureAirport, \_DepartureAirport-Name AS DepartureName, 'BANANE'  as  Col1
          WHERE AirlineID = 'LH'  AND ConnectionID = '0400'
             INTO @DATA(ls_conneection).

    out->write( ls_conneection ).












  ENDMETHOD.
ENDCLASS.
