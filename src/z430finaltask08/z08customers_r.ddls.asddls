@AbapCatalog.viewEnhancementCategory: [#PROJECTION_LIST]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Z08CUSTOMERS_R'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity Z08CUSTOMERS_R
  as select from z08customers

  association [0..*] to Z08CUST_ORDERS_R as _CustOrders on $projection.Customerid = _CustOrders.Customerid

{
  key customerid as Customerid,
      first_name as FirstName,
      last_name  as LastName,
      city       as City,
      street     as Street,
      postcode   as Postcode,

      _CustOrders
}
