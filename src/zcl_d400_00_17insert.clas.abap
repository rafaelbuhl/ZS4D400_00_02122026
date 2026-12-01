CLASS zcl_d400_00_17insert DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun .


  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_D400_00_17INSERT IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    DATA lt_house TYPE TABLE OF z09house.

    lt_house = VALUE #(
                        ( city = 'City-2'
                          house_id = 101
                          post_code = '80939'  )

                        ( city = 'City-2'
                          house_id = 103
                          post_code = '80936'  )

                        ).

    MODIFY z09house FROM TABLE @lt_house.




  ENDMETHOD.
ENDCLASS.
