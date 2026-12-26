# Zernio::DeleteAccount200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **message** | **String** |  | [optional] |
| **purged** | **Boolean** | Present with purge&#x3D;true. True if this request deleted the connection. Retained records and files can remain. | [optional] |
| **grace_period_ends_at** | **Time** | When the grace period ends. Cleanup can delete the connection after this time unless you reconnect. Absent with purge&#x3D;true. | [optional] |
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

