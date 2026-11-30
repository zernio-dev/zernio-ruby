# Zernio::SalesSettings

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **_id** | **String** | Zernio account ID of the billing connection (Paddle, Whop or Chargebee). |  |
| **platform** | **String** |  |  |
| **forward_sales** | **Boolean** | Whether the account&#39;s sales go to the profile&#39;s forwarding rules. |  |
| **forward_sales_since** | **Time** | When forwarding was turned on. Only sales paid from then on are sent; null while it is off. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::SalesSettings.new(
  _id: null,
  platform: null,
  forward_sales: null,
  forward_sales_since: null
)
```

