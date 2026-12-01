CLASS zcl_00_compute DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_COMPUTE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    DATA numbers1  TYPE i.
    DATA numbers2  TYPE i.
    DATA result TYPE p LENGTH 8 DECIMALS 2.

    numbers1 = -8.
    numbers2 = 3.

*    data(result) = numbers1 / numbers2.
    result = numbers1 / numbers2.

    DATA(output) = |{ numbers1 } / { numbers2 } = { result }  |.


    out->write( output ).


  ENDMETHOD.
ENDCLASS.
