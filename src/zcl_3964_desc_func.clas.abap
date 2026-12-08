CLASS zcl_3964_desc_func DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_3964_desc_func IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA text    TYPE string VALUE `  ABAP  `.
    DATA substring TYPE string VALUE `AB`.
    DATA offset    TYPE i      VALUE 1.

    out->write( |Text      = `{ text }`| ).
    out->write( |Substring = `{ substring }` | ).
    out->write( |Offset    = { offset } | ).

    out->write( '***************************************' ).
    out->write( 'Call different description functions' ).
    out->write( '***************************************' ).

    DATA(str_length) = strlen( text ).
    out->write( |str_length = { str_length } | ).

    DATA(num_of_char) = numofchar(  text ).
    out->write( |num_of_char = { num_of_char } | ).

    DATA(count_) = count(
      val = text
      sub = substring
      off = offset ).

    out->write( |count_ = { count_ } | ).


    DATA(find) = find(
      val = text
      sub = substring
      off = offset ).

    out->write( |find = { find } | ).

    DATA(count_any_of) = count_any_of(
      val = text
      sub = substring
      off = offset ).

    out->write( |count_any_of = { count_any_of } | ).

    DATA(find_any_of) = find_any_of(
      val = text
      sub = substring
      off = offset ).

    out->write( |find_any_of = { find_any_of } | ).


    DATA(count_any_not_of) = count_any_not_of(
      val = text
      sub = substring
      off = offset ).

    out->write( |count_any_not_of = { count_any_not_of } | ).


    DATA(find_any_not_of) = find_any_not_of(
      val = text
      sub = substring
      off = offset ).

    out->write( |find_any_not_of = { find_any_not_of } | ).

  ENDMETHOD.
ENDCLASS.
