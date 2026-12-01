@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Demo'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z00_R_CUSTOMER_1 as select from z00_customer
{
    key customer_id as CustomerId,
    name as Name,
    @EndUserText.label: 'Banane'
    first_name as FirstName,
    @EndUserText.label: 'Birne'
    post_code as PostCode,
    street as Street
}
