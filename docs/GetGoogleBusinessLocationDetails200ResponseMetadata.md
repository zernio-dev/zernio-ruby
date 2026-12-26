# Zernio::GetGoogleBusinessLocationDetails200ResponseMetadata

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **place_id** | **String** | Same as &#x60;location.placeId&#x60; | [optional] |
| **maps_uri** | **String** | Same as &#x60;location.mapsUri&#x60; | [optional] |
| **new_review_uri** | **String** | Same as &#x60;location.reviewUrl&#x60; | [optional] |
| **has_voice_of_merchant** | **Boolean** | Same as &#x60;location.isVerified&#x60; | [optional] |
| **has_google_updated** | **Boolean** | Google has updates for this location to review | [optional] |
| **has_pending_edits** | **Boolean** |  | [optional] |
| **can_delete** | **Boolean** |  | [optional] |
| **can_modify_service_list** | **Boolean** |  | [optional] |
| **can_have_food_menus** | **Boolean** |  | [optional] |
| **can_operate_health_data** | **Boolean** |  | [optional] |
| **can_operate_lodging_data** | **Boolean** |  | [optional] |
| **is_particularly_personal_place** | **Boolean** |  | [optional] |
| **duplicate_location** | **String** | Resource name of the location this one duplicates | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetGoogleBusinessLocationDetails200ResponseMetadata.new(
  place_id: null,
  maps_uri: null,
  new_review_uri: null,
  has_voice_of_merchant: null,
  has_google_updated: null,
  has_pending_edits: null,
  can_delete: null,
  can_modify_service_list: null,
  can_have_food_menus: null,
  can_operate_health_data: null,
  can_operate_lodging_data: null,
  is_particularly_personal_place: null,
  duplicate_location: null
)
```

