CLASS zcl_3964_param_string_func DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_3964_param_string_func IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA text  TYPE string VALUE `Let's talk about ABAP`.

    out->write( |Text: { text }| ).

    out->write( '********************************************************************' ).

    DATA(result_1) = find(
      val = text
      sub = 'A' ).

    out->write( |RESULT find( val = text sub = 'A' ) = { result_1 } | ).


    DATA(result_2) = find(
      val = text
      sub = 'A'
      case = abap_false ).

    out->write( |RESULT find( val = text sub = 'A' case = abap_false ) = { result_2 } | ).

    DATA(result_3) = find(
      val = text
      sub = 'A'
      case = abap_false
      occ =  -1 ).

    out->write( |RESULT find( val = text sub = 'A' case = abap_false occ =  -1 ) = { result_3 } | ).

    DATA(result_4) = find(
      val = text
      sub = 'A'
      case = abap_false
      occ =  -2 ).

    out->write( |RESULT find( val = text sub = 'A' case = abap_false occ =  -2 ) = { result_4 } | ).

    DATA(result_5) = find(
      val = text
      sub = 'A'
      case = abap_false
      occ =   2 ).

    out->write( |RESULT find( val = text sub = 'A' case = abap_false occ =   2 ) = { result_5 } | ).

    DATA(result_6) = find(
      val = text
      sub = 'A'
      case = abap_false
      occ = 2 off = 10 ).

    out->write( |RESULT find( val = text sub = 'A' case = abap_false occ = 2 off = 10 ) = { result_6 } | ).

    DATA(result_7) = find(
      val = text
      sub = 'A'
      case = abap_false
      occ = 2 off = 10
      len = 4 ).

    out->write( |RESULT find( val = text sub = 'A' case = abap_false occ = 2 off = 10 len = 4 ) = { result_7 } | ).


  ENDMETHOD.
ENDCLASS.
