# Zernio::UpdateChargebeeSettingsRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **forward_sales** | **Boolean** | Send new sales through the profile&#39;s forwarding rules that take the &#x60;chargebee&#x60; source. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::UpdateChargebeeSettingsRequest.new(
  forward_sales: null
)
```

