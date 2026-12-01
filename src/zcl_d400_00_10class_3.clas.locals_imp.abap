CLASS lcl_compute DEFINITION CREATE PUBLIC.

  PUBLIC SECTION.

    DATA mv_demo_01 TYPE string.
    DATA mv_demo_02 TYPE string.
    DATA mv_demo_03 TYPE string.
    DATA mv_demo_04 TYPE string.

    CLASS-DATA gv_demo_01 TYPE string.

    METHODS summe IMPORTING i_zahl1         TYPE i
                            i_zahl2         TYPE i
                  EXPORTING e_demo_01       TYPE i
                  RETURNING VALUE(r_result) TYPE i.
*                            VALUE(r_result1)  .      "Fehler


  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.





CLASS lcl_compute IMPLEMENTATION.


  METHOD summe.

    DATA lv_demo_01 TYPE i VALUE 333.
    r_result = i_zahl1 + i_zahl2.

 endmethod.

ENDCLASS.




