@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Z08CUSTOMERS_C_LIST'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z08CUSTOMERS_C_LIST
  as select from z08cust_orders
{
  key customerid    as Customerid,
      currency      as Currency,

      @Semantics.amount.currencyCode: 'Currency'
      sum( amount ) as Umsatz
}
group by
  customerid,
  currency
