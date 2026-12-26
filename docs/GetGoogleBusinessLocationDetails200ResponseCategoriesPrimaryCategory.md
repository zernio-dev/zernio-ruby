# Zernio::GetGoogleBusinessLocationDetails200ResponseCategoriesPrimaryCategory

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | Category resource name | [optional] |
| **display_name** | **String** | Human-readable category name | [optional] |
| **service_types** | [**Array&lt;GbpServiceType&gt;**](GbpServiceType.md) | Service types available for this category | [optional] |
| **more_hours_types** | [**Array&lt;GbpMoreHoursType&gt;**](GbpMoreHoursType.md) | Values &#x60;moreHours&#x60; accepts for this category | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetGoogleBusinessLocationDetails200ResponseCategoriesPrimaryCategory.new(
  name: null,
  display_name: null,
  service_types: null,
  more_hours_types: null
)
```

