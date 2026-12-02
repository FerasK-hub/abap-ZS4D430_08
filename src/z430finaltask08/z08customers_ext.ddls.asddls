@AbapCatalog.sqlViewAppendName: ''
@EndUserText.label: 'Z08CUSTOMERS_EXT'
extend view Z08CUSTOMERS_R with Z08CUSTOMERS_EXT
{
 z08customers.zzemail as ZZemail,
 z08customers.zzphone as ZZphone
}
