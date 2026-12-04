# Zernio::GetAdSpendStatement200ResponseAccountsInnerDaysInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **day** | **Date** | The account&#39;s local day the charge is for. |  |
| **spend_cents** | **Integer** |  |  |
| **fee_cents** | **Integer** |  |  |
| **final** | **Boolean** | True once the charge will not move; false while a true-up may still adjust it. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetAdSpendStatement200ResponseAccountsInnerDaysInner.new(
  day: null,
  spend_cents: null,
  fee_cents: null,
  final: null
)
```

