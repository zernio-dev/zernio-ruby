# Zernio::GetAdSpendStatement200ResponseAccountsInnerDaysInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **day** | **Date** | The account&#39;s local day the charge is for. |  |
| **spend_cents** | **Integer** |  |  |
| **fee_cents** | **Integer** |  |  |
| **final** | **Boolean** | True once the charge will not move; false while a true-up may still adjust it. |  |
| **held_spend_cents** | **Integer** | Google: cost Google served that day above what it bills (past twice the daily budget, or the month&#39;s limit). Google covers it, so it is never charged to your balance. | [optional] |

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

