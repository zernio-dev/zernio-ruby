# Zernio::SetManagedAdAccountMonthlyCapRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **monthly_cap_cents** | **Integer** | The cap in USD cents ($1 to $1,000,000), or null to remove it. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::SetManagedAdAccountMonthlyCapRequest.new(
  monthly_cap_cents: null
)
```

