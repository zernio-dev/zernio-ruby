# Zernio::GetGoogleBusinessLocationDetails200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **success** | **Boolean** |  |  |
| **account_id** | **String** |  |  |
| **location_id** | **String** |  |  |
| **location** | [**GetGoogleBusinessLocationDetails200ResponseLocation**](GetGoogleBusinessLocationDetails200ResponseLocation.md) |  |  |
| **title** | **String** | Business name | [optional] |
| **regular_hours** | [**GetGoogleBusinessLocationDetails200ResponseRegularHours**](GetGoogleBusinessLocationDetails200ResponseRegularHours.md) |  | [optional] |
| **special_hours** | [**GetGoogleBusinessLocationDetails200ResponseSpecialHours**](GetGoogleBusinessLocationDetails200ResponseSpecialHours.md) |  | [optional] |
| **profile** | [**GetGoogleBusinessLocationDetails200ResponseProfile**](GetGoogleBusinessLocationDetails200ResponseProfile.md) |  | [optional] |
| **website_uri** | **String** |  | [optional] |
| **phone_numbers** | [**GetGoogleBusinessLocationDetails200ResponsePhoneNumbers**](GetGoogleBusinessLocationDetails200ResponsePhoneNumbers.md) |  | [optional] |
| **categories** | [**GetGoogleBusinessLocationDetails200ResponseCategories**](GetGoogleBusinessLocationDetails200ResponseCategories.md) |  | [optional] |
| **service_items** | [**Array&lt;GetGoogleBusinessLocationDetails200ResponseServiceItemsInner&gt;**](GetGoogleBusinessLocationDetails200ResponseServiceItemsInner.md) | Services offered (returned when readMask includes &#39;serviceItems&#39;) | [optional] |
| **name** | **String** | Google resource name, &#x60;locations/{locationId}&#x60; | [optional] |
| **latlng** | [**GetGoogleBusinessLocationDetails200ResponseLatlng**](GetGoogleBusinessLocationDetails200ResponseLatlng.md) |  | [optional] |
| **storefront_address** | [**GetGoogleBusinessLocationDetails200ResponseStorefrontAddress**](GetGoogleBusinessLocationDetails200ResponseStorefrontAddress.md) |  | [optional] |
| **service_area** | [**GetGoogleBusinessLocationDetails200ResponseServiceArea**](GetGoogleBusinessLocationDetails200ResponseServiceArea.md) |  | [optional] |
| **open_info** | [**GetGoogleBusinessLocationDetails200ResponseOpenInfo**](GetGoogleBusinessLocationDetails200ResponseOpenInfo.md) |  | [optional] |
| **metadata** | [**GetGoogleBusinessLocationDetails200ResponseMetadata**](GetGoogleBusinessLocationDetails200ResponseMetadata.md) |  | [optional] |
| **more_hours** | [**Array&lt;GetGoogleBusinessLocationDetails200ResponseMoreHoursInner&gt;**](GetGoogleBusinessLocationDetails200ResponseMoreHoursInner.md) | Extra hours for a department or a type of customer | [optional] |
| **store_code** | **String** | Your own identifier for the location (returned when readMask includes &#39;storeCode&#39;) | [optional] |
| **language_code** | **String** | Language of the location (returned when readMask includes &#39;languageCode&#39;) | [optional] |
| **labels** | **Array&lt;String&gt;** | Your private tags (returned when readMask includes &#39;labels&#39;) | [optional] |
| **relationship_data** | [**GetGoogleBusinessLocationDetails200ResponseRelationshipData**](GetGoogleBusinessLocationDetails200ResponseRelationshipData.md) |  | [optional] |
| **ad_words_location_extensions** | [**GetGoogleBusinessLocationDetails200ResponseAdWordsLocationExtensions**](GetGoogleBusinessLocationDetails200ResponseAdWordsLocationExtensions.md) |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetGoogleBusinessLocationDetails200Response.new(
  success: null,
  account_id: null,
  location_id: null,
  location: null,
  title: null,
  regular_hours: null,
  special_hours: null,
  profile: null,
  website_uri: null,
  phone_numbers: null,
  categories: null,
  service_items: null,
  name: null,
  latlng: null,
  storefront_address: null,
  service_area: null,
  open_info: null,
  metadata: null,
  more_hours: null,
  store_code: null,
  language_code: null,
  labels: null,
  relationship_data: null,
  ad_words_location_extensions: null
)
```

