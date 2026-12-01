@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Demo'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z00_R_CUSTOMER as select from z00_customer
{
    key customer_id as CustomerId,
    name as Name,
    first_name as FirstName,
    post_code as PostCode
}
