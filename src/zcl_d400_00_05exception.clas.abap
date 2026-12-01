CLASS zcl_d400_00_05exception DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_D400_00_05EXCEPTION IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA lv_demo_01 TYPE i VALUE 100.
    DATA lv_demo_02 TYPE i VALUE 2.

    DATA lv_result TYPE i.
    lv_result = 100.


    TRY.
        lv_result = lv_demo_01 / lv_demo_02.

        out->write( `Result: `  && lv_result  ).

      CATCH cx_sy_zerodivide."  INTO DATA(lx_cx_sy_zerodivide).
*
        out->write( 'Keine Division durch Null'   ).
*
**        out->write( lx_cx_sy_zerodivide->get_text( ) ).
*        lv_demo_02 = 2.
**        RETRY.
*      CATCH cx_root INTO DATA(lx_root). "Für die restlichen Ausnahmen"Up Cast
*
**       out->write( 'Unbekannter Fehler!'   ).
*        out->write( lx_root->get_text(  )   ).



    ENDTRY.








*    out->write( lv_result  ).


  ENDMETHOD.
ENDCLASS.
