# Zernio::DeleteAccount200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **message** | **String** |  | [optional] |
| **purged** | **Boolean** | Present with purge&#x3D;true: whether the account and its data were deleted. False only when the account was reconnected before the delete. | [optional] |
| **grace_period_ends_at** | **Time** | When the account is deleted for good unless reconnected. Absent with purge&#x3D;true. | [optional] |
| **warning** | [**DeleteAccount200ResponseWarning**](DeleteAccount200ResponseWarning.md) |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::DeleteAccount200Response.new(
  message: null,
  purged: null,
  grace_period_ends_at: null,
  warning: null
)
```

