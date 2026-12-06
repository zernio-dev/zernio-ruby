# Zernio::DeleteAccount200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **message** | **String** |  | [optional] |
| **grace_period_ends_at** | **Time** | When the account is deleted for good unless reconnected | [optional] |
| **warning** | [**DeleteAccount200ResponseWarning**](DeleteAccount200ResponseWarning.md) |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::DeleteAccount200Response.new(
  message: null,
  grace_period_ends_at: null,
  warning: null
)
```

