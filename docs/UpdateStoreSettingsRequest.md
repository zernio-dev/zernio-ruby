# Zernio::UpdateStoreSettingsRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **forward_orders** | **Boolean** | Send each paid order as &#x60;Purchase&#x60; through the profile&#39;s forwarding rules that take the store&#39;s source. A Shopify order goes with the event id the Zernio Shopify pixel uses for it, so a platform counts the pair once. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::UpdateStoreSettingsRequest.new(
  forward_orders: null
)
```

