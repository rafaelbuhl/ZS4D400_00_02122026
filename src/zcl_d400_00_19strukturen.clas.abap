CLASS zcl_d400_00_19strukturen DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun .


  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_D400_00_19STRUKTUREN IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA ls_demo_01 TYPE symsg.
    DATA ls_demo_03 TYPE /DMO/I_Connection.


    TYPES BEGIN OF ty_demo_02.
    TYPES col1 TYPE i.
    TYPES col2 TYPE c LENGTH 10.
    INCLUDE TYPE /DMO/I_Connection.
    TYPES name TYPE /DMO/I_Carrier-Name.
    TYPES END OF ty_demo_02.


    DATA ls_demo_02 TYPE ty_demo_02.

    DATA BEGIN OF ls_demo_04.
    DATA col1 TYPE i.
    DATA col2 TYPE c LENGTH 10.
    INCLUDE TYPE /DMO/I_Connection.
    DATA name TYPE /DMO/I_Carrier-Name.
    DATA END OF ls_demo_04.


    DATA: BEGIN OF ls_demo_05,
            col1 TYPE i,
            col2 TYPE c LENGTH 10.
            INCLUDE TYPE /DMO/I_Connection.
    DATA:   name TYPE /DMO/I_Carrier-Name,
          END OF ls_demo_05.

    DATA: BEGIN OF ls_demo_06,
            col1 TYPE i,
            col2 TYPE c LENGTH 10,
            name TYPE /DMO/I_Carrier-Name.
            INCLUDE TYPE /DMO/I_Connection.
  DATA  END OF ls_demo_06.


    DATA: BEGIN OF ls_demo_07,
            col1 TYPE i,
            col2 TYPE c LENGTH 10,
            name TYPE /DMO/I_Carrier-Name,
            demo TYPE /DMO/I_Connection,
          END OF ls_demo_07.

    DATA lt_demo LIKE TABLE OF ls_demo_07.



    ls_demo_07-demo-AirlineID = 'LH'.
    ls_demo_07-col1 = 300.
    ls_demo_07-col2 = 'ABC'.
    ls_demo_07-demo-ConnectionID = '0400'.


*******************************************


    ls_demo_06-AirlineID = 'LH'.
    ls_demo_06-col1 = 200.
    ls_demo_06-ConnectionID = '0400'.

    out->write( ls_demo_06 ).


*******************************************

    ls_demo_02-AirlineID = 'AAA'.
    ls_demo_02 = VALUE #( col1 = 100
                          col2 = 'ABCD'
*                         AirlineID = 'LH'
                          ConnectionID = '0400'
                         ).


    ls_demo_02 = VALUE #( ). " wie CLEAR ls_demo_02.




*   ls_demo_02 = itab[ 20 ].



  ENDMETHOD.
ENDCLASS.
