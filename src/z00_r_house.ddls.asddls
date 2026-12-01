@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Demo'
@Metadata.ignorePropagatedAnnotations: true
define view entity z00_r_house as select from z00house
{
    key house_id as HouseId,
    street as Street,
    post_code as PostCode,
    @EndUserText.label: 'Stadt'
    city as City
}
