# Zernio::GetGoogleBusinessLocationDetails200ResponseRelationshipData

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **parent_location** | [**GetGoogleBusinessLocationDetails200ResponseRelationshipDataParentLocation**](GetGoogleBusinessLocationDetails200ResponseRelationshipDataParentLocation.md) |  | [optional] |
| **children_locations** | [**Array&lt;GetGoogleBusinessLocationDetails200ResponseRelationshipDataParentLocation&gt;**](GetGoogleBusinessLocationDetails200ResponseRelationshipDataParentLocation.md) |  | [optional] |
| **parent_chain** | **String** |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetGoogleBusinessLocationDetails200ResponseRelationshipData.new(
  parent_location: null,
  children_locations: null,
  parent_chain: null
)
```

