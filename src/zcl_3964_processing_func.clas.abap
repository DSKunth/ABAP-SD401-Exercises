CLASS zcl_3964_processing_func DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_3964_processing_func IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA text TYPE string      VALUE ` SAP BTP,   ABAP Environment  `.

    out->write( |Text = { text } | ).
    out->write( |String length = { strlen( text ) }| ).
    out->write( |Num of charac = { numofchar( text ) }| ).
    out->write( '*******************************************************' ).


    out->write( 'Change Case of characters' ).
**********************************************************************
    out->write( |TO_UPPER         = {   to_upper(  text ) } | ).
    out->write( |TO_LOWER         = {   to_lower(  text ) } | ).
    out->write( |TO_MIXED         = {   to_mixed(  text ) } | ).
    out->write( |FROM_MIXED       = { from_mixed(  text ) } | ).
    out->write( '*******************************************************' ).

   out->write( 'Change order of characters' ).
**********************************************************************
    out->write( |REVERSE               = {  reverse( text ) } | ).
    out->write( |SHIFT_LEFT  (places:3)= {  shift_left(  val = text places   = 3  ) } | ).
    out->write( |SHIFT_RIGHT (places:3)= {  shift_right( val = text places   = 3  ) } | ).
    out->write( |SHIFT_LEFT  (circ:3)  = {  shift_left(  val = text circular = 3  ) } | ).
    out->write( |SHIFT_RIGHT (circ:3)  = {  shift_right( val = text circular = 3  ) } | ).
    out->write( '*******************************************************' ).


    out->write( 'Extract a Substring: ABAP' ).
**********************************************************************
    out->write( |SUBSTRING (off:4 len:10) = {  substring(        val = text off = 4 len = 10 ) } | ).
    out->write( |SUBSTRING_FROM           = {  substring_from(   val = text sub = 'ABAP'     ) } | ).
    out->write( |SUBSTRING_AFTER          = {  substring_after(  val = text sub = 'ABAP'     ) } | ).
    out->write( |SUBSTRING_TO             = {  substring_to(     val = text sub = 'ABAP'     ) } | ).
    out->write( |SUBSTRING_BEFORE         = {  substring_before( val = text sub = 'ABAP'     ) } | ).
    out->write( '*******************************************************' ).


    out->write( 'Condense, REPEAT and Segment' ).
**********************************************************************
    out->write( |CONDENSE                 = {   condense( val = text ) } | ).
    out->write( |REPEAT (occ:2)           = {   repeat(   val = text occ = 2 ) } | ).

    out->write( |SEGMENT1 (sep:, index:1) = {   segment(  val = text sep = ',' index = 1 ) } |  ).
    out->write( |SEGMENT2 (sep:, index:2) = {   segment(  val = text sep = ',' index = 2 ) } |  ).
    out->write( '*******************************************************' ).

  ENDMETHOD.
ENDCLASS.
