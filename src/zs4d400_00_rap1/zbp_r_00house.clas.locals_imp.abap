CLASS lhc_zr_00house DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS:
      get_global_authorizations FOR GLOBAL AUTHORIZATION
        IMPORTING
        REQUEST requested_authorizations FOR house
        RESULT result,
      getcities FOR VALIDATE ON SAVE
            keys FOR house~getcities.

ENDCLASS.

CLASS lhc_zr_00house IMPLEMENTATION.
  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD getCities.

  DATA connections_upd TYPE TABLE FOR UPDATE zr_00house.

    READ ENTITIES OF zr_00house IN LOCAL MODE ENTITY house
       FIELDS ( PostCode )
          WITH CORRESPONDING #( keys )
          RESULT DATA(houses).

    LOOP AT houses INTO DATA(house).



    ENDLOOP.




  ENDMETHOD.

ENDCLASS.
