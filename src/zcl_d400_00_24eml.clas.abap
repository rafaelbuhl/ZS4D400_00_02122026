CLASS zcl_d400_00_24eml DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.



  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_D400_00_24EML IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.



*     message 'Demo' type 'I'.

    DATA input_keys1 TYPE TABLE FOR READ IMPORT zc_00house.




    "Lesen
    DATA input_keys TYPE TABLE FOR READ IMPORT /DMO/I_AgencyTP.
    DATA result_tab TYPE TABLE FOR READ RESULT /DMO/I_AgencyTP.


    input_keys = VALUE #( ( AgencyID = '070050' ) ).


    READ ENTITIES OF /DMO/I_AgencyTP  ENTITY /DMO/Agency
       ALL FIELDS WITH input_keys
          RESULT result_tab.

    out->write( result_tab ).

    "Ändern

    DATA update_tab TYPE TABLE FOR UPDATE /DMO/I_AgencyTP.
    update_tab = VALUE #( ( AgencyID = '070050' Name = 'Demo for Update'  )    ).

    MODIFY ENTITIES OF /DMO/I_AgencyTP ENTITY /DMO/Agency
         UPDATE FIELDS ( Name )   WITH update_tab.

    COMMIT ENTITIES.


*************************************************************
    "Ändern
    DATA input_keys_house TYPE TABLE FOR READ IMPORT zc_00house.
    DATA result_tab_house TYPE TABLE FOR READ RESULT zc_00house.
    DATA update_tab_house TYPE TABLE FOR UPDATE zc_00house.

    update_tab_house = VALUE #( ( HouseID = '0010'   Street = 'Update 08:46'   ) ).

    DATA ls_demo_01 LIKE LINE OF update_tab_house.

    DATA(ls_demo_02) = ls_demo_01-%data.


    ls_demo_01 = update_tab_house[ 1 ].
    ls_demo_02 = update_tab_house[ 1 ]-%data.
    DATA(ls_demo_key) = update_tab_house[ 1 ]-%key.
    DATA(ls_demo_tky) = update_tab_house[ 1 ]-%tky.
    DATA(ls_demo_data_street_1) = update_tab_house[ 1 ]-%data-Street.
    DATA(ls_demo_data_street_2) = update_tab_house[ 1 ]-Street.
    DATA(ls_demo_pky) = update_tab_house[ 1 ]-%pky.




    MODIFY ENTITIES OF zc_00house ENTITY house
      UPDATE FIELDS ( Street  ) WITH update_tab_house.
    COMMIT ENTITIES.




  ENDMETHOD.
ENDCLASS.
