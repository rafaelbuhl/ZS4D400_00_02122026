CLASS lcl_house DEFINITION CREATE PRIVATE FINAL.

  PUBLIC SECTION.
    TYPES: tab TYPE STANDARD TABLE OF REF TO lcl_house WITH DEFAULT KEY.

    CLASS-METHODS set_houses.
    CLASS-METHODS get_houses  RETURNING VALUE(rt_houses) TYPE string_table.


  PROTECTED SECTION.
  PRIVATE SECTION.
    METHODS constructor
      IMPORTING
        i_house_id  TYPE z00house-house_id
        i_street    TYPE z00house-street
        i_post_code TYPE z00house-post_code
        i_city      TYPE z00house-city.

    CLASS-DATA gt_collection TYPE tab.
    DATA house_id TYPE z00house-house_id.
    DATA street TYPE z00house-street.
    DATA post_code TYPE z00house-post_code.
    DATA city TYPE z00house-city.
ENDCLASS.

CLASS lcl_house IMPLEMENTATION.

  METHOD constructor.
    me->house_id = i_house_id.
    me->street = i_street.
    me->post_code = i_post_code.
    me->city = i_city.
  ENDMETHOD.

  METHOD set_houses.
    SELECT FROM z00house FIELDS * INTO @DATA(gs_house).

      APPEND NEW lcl_house(
      i_house_id  = gs_house-house_id
      i_street    = gs_house-street
      i_post_code = gs_house-post_code
      i_city      = gs_house-city ) TO gt_collection.
    ENDSELECT.
  ENDMETHOD.

  METHOD get_houses.
    LOOP AT gt_collection INTO DATA(lo_collection).
      APPEND |HouseId:   { lo_collection->house_id } | TO rt_houses.
      APPEND |Street:    { lo_collection->street } | TO rt_houses.
      APPEND |Post Code: { lo_collection->post_code } | TO rt_houses.
      APPEND |City:      { lo_collection->city } | TO rt_houses.
    ENDLOOP.
  ENDMETHOD.

ENDCLASS.








