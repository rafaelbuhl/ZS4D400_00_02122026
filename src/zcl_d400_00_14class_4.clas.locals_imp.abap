*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations


CLASS lcl_demo_01 DEFINITION CREATE PUBLIC.

  PUBLIC SECTION.
    CLASS-DATA gv_demo_01 TYPE string VALUE 'ABCDE'.
    DATA mv_demo_01 TYPE i VALUE 100.
    DATA mv_demo_02 TYPE i VALUE 200.

     METHODs meth_01 IMPORTING iv_demo_01 type i
                               iv_demo_02 type i
                     EXPORTING ev_demo_03 type i.

     METHODs meth_02 IMPORTING iv_demo_01 type i.



  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.

CLASS lcl_demo_01 IMPLEMENTATION.

  METHOD meth_01.

  ENDMETHOD.

  METHOD meth_02.

  ENDMETHOD.

ENDCLASS.
