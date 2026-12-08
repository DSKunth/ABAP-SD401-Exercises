CLASS zcl_3964_predicate_func DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_3964_predicate_func IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA text      TYPE string VALUE `ABAP 123`.
  DATA substring TYPE string VALUE `AB`.

  out->write( `--- Input Data ---` ).
  out->write( |Text: { text }| ).
  out->write( |Substring: { substring }| ).
  out->write( ` ` ).

  " 1. CONTAINS and COUNT
  out->write( `--- CONTAINS and COUNT ---` ).

  DATA(result_contains) = xsdbool(
    contains(
      val = text
      sub = substring
    )
  ).

  DATA(result_count) = count(
    val = text
    sub = substring
  ).

  out->write( |CONTAINS: { COND string( WHEN result_contains THEN `TRUE` ELSE `FALSE` ) }| ).
  out->write( |COUNT: { result_count }| ).
  out->write( ` ` ).

  " 2. CONTAINS_ANY_OF and COUNT_ANY_OF
  out->write( `--- ANY OF ---` ).

  DATA(result_contains_any) = xsdbool(
   contains_any_of(
    val = text
    sub = substring
   )
  ).

  DATA(result_count_any) = count_any_of(
    val = text
    sub = substring
  ).

  out->write( |CONTAINS_ANY_OF: { COND string( WHEN result_contains_any THEN `TRUE` ELSE `FALSE` ) }| ).
  out->write( |COUNT_ANY_OF: { result_count_any }| ).
  out->write( ` ` ).

  " 3. CONTAINS_ANY_NOT_OF and COUNT_ANY_NOT_OF
  out->write( `--- ANY NOT OF ---` ).

  DATA(result_contains_not) = xsdbool(
    contains_any_not_of(
      val = text
      sub = substring
    )
  ).

  DATA(result_count_not) = count_any_not_of(
    val = text
    sub = substring
  ).

  out->write( |CONTAINS_ANY_NOT_OF: { COND string( WHEN result_contains_not THEN `TRUE` ELSE `FALSE` ) }| ).
  out->write( |COUNT_ANY_NOT_OF: { result_count_not }| ).
  out->write( ` ` ).

  " 4. MATCHES
  out->write( `--- MATCHES ---` ).

  DATA(result_matches) = xsdbool(
    matches(
      val  = text
      pcre = `^[A-Z]{4} [0-9]{3}$`
    )
  ).

  out->write( |MATCHES: { COND string( WHEN result_matches THEN `TRUE` ELSE `FALSE` ) }| ).
  out->write( ` ` ).

  out->write( 'xsdbool( ) converts the logical result into an ABAP Boolean-compatible value (abap_true or abap_false).' ).
  out->write( ` ` ).

  " 5. Alternative: Use IF statements
  out->write( `--- IF statements ---` ).

  IF contains( val = text sub = substring ).
    out->write( `CONTAINS: TRUE` ).
  ELSE.
    out->write( `CONTAINS: FALSE` ).
  ENDIF.


  ENDMETHOD.
ENDCLASS.
