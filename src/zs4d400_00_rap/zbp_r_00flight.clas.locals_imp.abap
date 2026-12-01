CLASS lhc_zr_00flight DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS:
      get_global_authorizations FOR GLOBAL AUTHORIZATION
        IMPORTING
        REQUEST requested_authorizations FOR Flight
        RESULT result,
      validatePrice FOR VALIDATE ON SAVE
       keys FOR Flight~validatePrice.
ENDCLASS.

CLASS lhc_zr_00flight IMPLEMENTATION.
  METHOD get_global_authorizations.
  ENDMETHOD.
  METHOD validatePrice.
    DATA failed_record LIKE LINE OF failed-flight.
    DATA reported_record LIKE LINE OF reported-flight.

    READ ENTITIES OF zr_00flight IN LOCAL MODE
     ENTITY Flight FIELDS ( Price )
       WITH CORRESPONDING #( keys )
         RESULT DATA(flights).
    LOOP AT flights INTO DATA(flight).
      CHECK flight-Price <= 0.
      reported_record-%tky = flight-%tky.
      reported_record-%msg = me->new_message(
                               id       = '/LRN/S4D400'
                               number   = '101'
                               severity = if_abap_behv_message=>severity-error ).
      reported_record-%element-price = if_abap_behv=>mk-on.
      APPEND reported_record TO reported-flight.

****************************************************************

*      failed_record-%tky = flight-%tky.                   "Variante 1
*      APPEND failed_record TO failed-flight.

      failed-flight = VALUE #( ( %tky = flight-%tky  ) ). "Variante 2.

    ENDLOOP.





  ENDMETHOD.

ENDCLASS.
