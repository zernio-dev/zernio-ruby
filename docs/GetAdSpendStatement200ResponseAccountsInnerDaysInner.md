# Zernio::GetAdSpendStatement200ResponseAccountsInnerDaysInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **day** | **Date** | The account&#39;s local day the charge is for. |  |
| **spend_cents** | **Integer** |  |  |
| **fee_cents** | **Integer** |  |  |
| **final** | **Boolean** | True once the charge will not move; false while a true-up may still adjust it. |  |
| **held_spend_cents** | **Integer** | Google: spend Google served above what can be billed so far. Cost above 2x the daily budget is never charged; other excess may be charged later in the month. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetAdSpendStatement200ResponseAccountsInnerDaysInner.new(
  day: null,
  spend_cents: null,
  fee_cents: null,
  final: null,
  held_spend_cents: null
)
```

