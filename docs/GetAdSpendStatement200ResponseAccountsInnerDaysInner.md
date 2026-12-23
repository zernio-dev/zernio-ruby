# Zernio::GetAdSpendStatement200ResponseAccountsInnerDaysInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **day** | **Date** | The account&#39;s local day the charge is for. |  |
| **spend_cents** | **Integer** |  |  |
| **fee_cents** | **Integer** |  |  |
| **final** | **Boolean** | True once the charge will not move; false while a true-up may still adjust it. |  |
| **held_spend_cents** | **Integer** | Google: spend Google served above what can be billed so far. Cost above 2x the daily budget is never charged; other excess may be charged later in the month. | [optional] |
| **account_currency** | **String** | Non-USD accounts only: ISO 4217 currency of the ad account (&#x60;EUR&#x60; or &#x60;GBP&#x60;). | [optional] |
| **native_spend_cents** | **Integer** | Non-USD accounts only: cumulative day spend in the account&#39;s native currency cents. | [optional] |
| **fx_rate** | **Float** | Non-USD accounts only: locked daily ECB reference rate (USD per 1 unit of &#x60;accountCurrency&#x60;, 0% pass-through). | [optional] |
| **fx_rate_date** | **Date** | Non-USD accounts only: ECB publication date in force on the day. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetAdSpendStatement200ResponseAccountsInnerDaysInner.new(
  day: null,
  spend_cents: null,
  fee_cents: null,
  final: null,
  held_spend_cents: null,
  account_currency: null,
  native_spend_cents: null,
  fx_rate: null,
  fx_rate_date: null
)
```

