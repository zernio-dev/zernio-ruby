# Zernio::GetGoogleBusinessLocationDetails200ResponseStorefrontAddress

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **region_code** | **String** | CLDR country or region code, such as US | [optional] |
| **language_code** | **String** |  | [optional] |
| **postal_code** | **String** |  | [optional] |
| **sorting_code** | **String** |  | [optional] |
| **administrative_area** | **String** | State or province | [optional] |
| **locality** | **String** | City or town | [optional] |
| **sublocality** | **String** |  | [optional] |
| **address_lines** | **Array&lt;String&gt;** |  | [optional] |
| **recipients** | **Array&lt;String&gt;** |  | [optional] |
| **organization** | **String** |  | [optional] |
| **revision** | **Integer** |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetGoogleBusinessLocationDetails200ResponseStorefrontAddress.new(
  region_code: null,
  language_code: null,
  postal_code: null,
  sorting_code: null,
  administrative_area: null,
  locality: null,
  sublocality: null,
  address_lines: null,
  recipients: null,
  organization: null,
  revision: null
)
```

