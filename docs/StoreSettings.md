# Zernio::StoreSettings

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **_id** | **String** | Zernio account ID of the store connection. |  |
| **platform** | **String** |  |  |
| **forward_orders** | **Boolean** | Whether the store&#39;s paid orders go to the profile&#39;s forwarding rules. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::StoreSettings.new(
  _id: null,
  platform: null,
  forward_orders: null
)
```

