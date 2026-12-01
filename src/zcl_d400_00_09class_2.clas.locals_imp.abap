CLASS lcl_connection DEFINITION CREATE PUBLIC.

  PUBLIC SECTION.

    CLASS-DATA conn_counter TYPE i.

    METHODS set_attributes IMPORTING i_carrier_id TYPE /dmo/carrier_id
                                     i_connection TYPE /dmo/connection_id
                           RAISING
                             cx_abap_invalid_value.

    METHODS get_attributes IMPORTING out          TYPE REF TO if_oo_adt_classrun_out
                           EXPORTING e_carrier_id TYPE /dmo/carrier_id
                                     e_connection TYPE /dmo/connection_id.



  PROTECTED SECTION.
  PRIVATE SECTION.
    DATA carrier_id TYPE /dmo/carrier_id.
    DATA connection_id TYPE /dmo/connection_id.
    DATA demo_01 TYPE string VALUE 'ABCD'.
ENDCLASS.

CLASS lcl_connection IMPLEMENTATION.

  METHOD set_attributes.

    IF i_carrier_id IS INITIAL OR i_connection IS INITIAL.
      RAISE EXCEPTION TYPE cx_abap_invalid_value.
    ENDIF.

    me->carrier_id = i_carrier_id.
    me->connection_id = i_connection.
    conn_counter += 1.
  ENDMETHOD.

  METHOD get_attributes.
    DATA demo_01 TYPE string VALUE 'ZZZZ'.
    out->write( me->demo_01 ). "-> Attribute
    out->write( demo_01 ).     "-> Variable


    e_carrier_id = me->carrier_id.
    e_connection = me->connection_id.



  ENDMETHOD.

ENDCLASS.
