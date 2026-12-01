CLASS zcl_00_branch DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_BRANCH IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    DATA numbers1  TYPE i.
    DATA numbers2  TYPE i.
    DATA result TYPE p LENGTH 8 DECIMALS 2.
    DATA op TYPE c LENGTH 1.
    DATA output TYPE string.

    numbers1 = 2323.
    numbers2 = 232.
    op = '+'.

    CASE op.
      WHEN '+'.
        result = numbers1 + numbers2.
      WHEN '-'.
        result = numbers1 - numbers2.
      WHEN '*'.
        result = numbers1 * numbers2.
      WHEN '/'.
        TRY.
            result = numbers1 / numbers2.
          CATCH cx_sy_zerodivide.
            output = |Division durch Null ist nicht erlaubt!|.
        ENDTRY.
        WHEN OTHERS.
      output = |Der Operator '{ op }' ist nicht gültig! |.
    ENDCASE.

    IF output IS INITIAL.
      output = |{ numbers1 } { op } { numbers2 } = { result NUMBER = USER }  |.
    ENDIF.

    out->write( output ).


  ENDMETHOD.
ENDCLASS.
