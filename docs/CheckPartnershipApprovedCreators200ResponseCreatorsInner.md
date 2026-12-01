# Zernio::CheckPartnershipApprovedCreators200ResponseCreatorsInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **username** | **String** |  | [optional] |
| **id** | **String** | Instagram account ID. Null when Instagram cannot find a professional account with that username. | [optional] |
| **approved** | **Boolean** |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CheckPartnershipApprovedCreators200ResponseCreatorsInner.new(
  username: null,
  id: null,
  approved: null
)
```

