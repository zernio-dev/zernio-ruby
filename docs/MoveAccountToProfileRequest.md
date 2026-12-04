# Zernio::MoveAccountToProfileRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_id** | **String** | Target profile ID (must be a valid ObjectId and a profile of the same team as the account). |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::MoveAccountToProfileRequest.new(
  profile_id: null
)
```

