CLASS zcl_tab_fill_cust_orders DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_tab_fill_cust_orders IMPLEMENTATION.


METHOD if_oo_adt_classrun~main.

SELECT FROM Z08CUST_ORDERS_R(
                p_customerid = '0000000001' )
    FIELDS Orderid,
           Customerid,
           \_Customer-FirstName AS FirstName,
           \_Customer-LastName  AS LastName,
           \_Customer-ZZEmail     AS Email,
           \_Customer-ZZPhone     AS Phone,
           Amount,
           Currency
    INTO TABLE @DATA(lt_result).

  out->write( lt_result ).

return.

********************************************************


  DATA lt_customers TYPE STANDARD TABLE OF z08customers
                    WITH EMPTY KEY.
  DATA lt_orders TYPE STANDARD TABLE OF z08cust_orders
                 WITH EMPTY KEY.

  lt_customers = VALUE #(
    ( customerid = '0000000001'
      first_name = 'Anna'
      last_name  = 'Mueller'
      city       = 'Bremen'
      street     = 'Musterstrasse 10'
      postcode   = '28195' )

    ( customerid = '0000000002'
      first_name = 'Max'
      last_name  = 'Schmidt'
      city       = 'Hamburg'
      street     = 'Beispielweg 5'
      postcode   = '20095' )

    ( customerid = '0000000003'
      first_name = 'Sara'
      last_name  = 'Weber'
      city       = 'Berlin'
      street     = 'Teststrasse 20'
      postcode   = '10115' )
  ).

  lt_orders = VALUE #(
    currency = 'EUR'

    ( orderid    = '0000000101'
      customerid = '0000000001'
      amount     = '150.00' )

    ( orderid    = '0000000102'
      customerid = '0000000001'
      amount     = '250.50' )

    ( orderid    = '0000000103'
      customerid = '0000000002'
      amount     = '99.90' )

    ( orderid    = '0000000104'
      customerid = '0000000003'
      amount     = '420.00' )
  ).

  MODIFY z08customers FROM TABLE @lt_customers.
  IF sy-subrc <> 0.
    ROLLBACK WORK.
    out->write( 'Fehler beim Speichern der Kunden.' ).
    RETURN.
  ENDIF.

  MODIFY z08cust_orders FROM TABLE @lt_orders.
  IF sy-subrc <> 0.
    ROLLBACK WORK.
    out->write( 'Fehler beim Speichern der Bestellungen.' ).
    RETURN.
  ENDIF.

  COMMIT WORK.

  out->write( '3 Kunden und 4 Bestellungen gespeichert.' ).
  out->write( lt_customers ).
  out->write( lt_orders ).

ENDMETHOD.


ENDCLASS.
