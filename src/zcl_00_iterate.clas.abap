CLASS zcl_00_iterate DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_ITERATE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    CONSTANTS max_count TYPE i VALUE 20.
    DATA numbers TYPE TABLE OF i.
    DATA output TYPE TABLE OF string.

    DO max_count TIMES.
      CASE sy-index.
        WHEN 1.
          APPEND 0 TO numbers.
        WHEN 2.
          APPEND 1 TO numbers.
        WHEN OTHERS.
          APPEND   numbers[ sy-index - 2 ]
                 + numbers[ sy-index - 1 ]
            TO numbers.
      ENDCASE.
    ENDDO.

*    DATA(counter) = 0.
    LOOP AT numbers INTO DATA(number).
*      counter = counter + 1.   "counter += 1.
      APPEND | { sy-tabix WIDTH = 4  ALIGN = RIGHT PAD = '0000' }: { number WIDTH = 10 ALIGN = RIGHT  } |
            TO output.
    ENDLOOP.

    out->write(
                data = output
                name = |Die ersten { max_count  } Fibonacci Zahlen |
                  ).



  ENDMETHOD.
ENDCLASS.
