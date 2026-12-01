*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations


CLASS lcl_demo_01 DEFINITION CREATE PUBLIC.

  PUBLIC SECTION.
    CLASS-DATA gv_demo_01 TYPE string VALUE 'ABCDE'.
    CLASS-METHODS class_constructor.
    DATA mv_demo_01 TYPE i VALUE 100.
    DATA mv_demo_02 TYPE i VALUE 200.

     METHODs meth_01 IMPORTING iv_demo_01 type i
                               iv_demo_02 type i
                     EXPORTING ev_demo_03 type i.

     METHODS constructor
       IMPORTING
         iv_demo_01 TYPE i OPTIONAL
         iv_demo_02 TYPE i OPTIONAL.
     METHODs meth_02 IMPORTING iv_demo_01 type i.
     METHODS: get_mv_demo_01 RETURNING value(r_result) TYPE i,
              get_mv_demo_02 RETURNING value(r_result) TYPE i,
              set_mv_demo_01 IMPORTING iv_mv_demo_01 TYPE i.





  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.

CLASS lcl_demo_01 IMPLEMENTATION.

  METHOD class_constructor.
    data gv_demo_01 type i VALUE 100.
    gv_demo_01 = 300.


  ENDMETHOD.

  METHOD constructor.

    me->mv_demo_01 = iv_demo_01.
    me->mv_demo_02 = iv_demo_02.

  ENDMETHOD.

  METHOD meth_01.

  ENDMETHOD.

  METHOD meth_02.

  ENDMETHOD.

  METHOD get_mv_demo_01.
    r_result = me->mv_demo_01.
  ENDMETHOD.

  METHOD get_mv_demo_02.
    r_result = me->mv_demo_02.
  ENDMETHOD.

  METHOD set_mv_demo_01.
    me->mv_demo_01 = iv_mv_demo_01.
  ENDMETHOD.

ENDCLASS.
