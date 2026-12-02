@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Z08CUST_ORDERS_R'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z08CUST_ORDERS_R
  
  with parameters
    p_customerid : z08customerid
   
  as select from z08cust_orders

  association [1..1] to Z08CUSTOMERS_R as _Customer on $projection.Customerid = _Customer.Customerid

{
  key orderid    as Orderid,

      @Consumption.valueHelpDefinition: [{
      entity: {
      name: 'Z08CUSTOMERS_R',
      element: 'Customerid'
      }
      }]
      @ObjectModel.foreignKey.association: '_Customer'
      customerid as Customerid,
      
      @Semantics.amount.currencyCode: 'Currency'
      amount     as Amount,
      currency   as Currency,

      _Customer
}where customerid = $parameters.p_customerid
