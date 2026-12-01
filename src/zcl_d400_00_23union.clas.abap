CLASS zcl_d400_00_23union DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.



  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_D400_00_23UNION IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    SELECT FROM /dmo/i_carrier
          FIELDS 'Airline' AS type, AirlineID AS id, name
            WHERE CurrencyCode = 'GBP'
    UNION ALL
    SELECT FROM /DMO/I_Airport
          FIELDS 'Airport' AS type, AirportID AS id, name
            WHERE City = 'London'

    INTO TABLE @DATA(lt_result).


    SELECT FROM /dmo/i_carrier FIELDS 'ABC' AS demo, '111' AS demo1
    UNION
    SELECT FROM /DMO/I_Airport FIELDS 'AAA' AS demo, '222' AS demo1
    INTO TABLE @DATA(lt_result1).



    out->write( lt_result ).

    out->write( lt_result1 ).



    DATA demo_01 TYPE i.




  ENDMETHOD.
ENDCLASS.
