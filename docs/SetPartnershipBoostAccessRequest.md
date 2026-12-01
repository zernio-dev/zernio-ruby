# Zernio::SetPartnershipBoostAccessRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** |  |  |
| **media_id** | **String** | Instagram media ID of one of the creator account posts. |  |
| **brand_username** | **String** |  |  |
| **allowed** | **Boolean** | True lets the brand boost the post, false withdraws it. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::SetPartnershipBoostAccessRequest.new(
  account_id: null,
  media_id: null,
  brand_username: null,
  allowed: null
)
```

