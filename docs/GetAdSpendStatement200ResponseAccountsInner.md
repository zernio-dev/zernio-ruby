# Zernio::GetAdSpendStatement200ResponseAccountsInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **managed_ad_account_id** | **String** |  |  |
| **enrollment_id** | **String** | The business the account was opened for. |  |
| **spend_cents** | **Integer** |  |  |
| **fee_cents** | **Integer** |  |  |
| **account_currency** | **String** | Non-USD accounts only: ISO 4217 currency of the ad account (&#x60;EUR&#x60; or &#x60;GBP&#x60;). | [optional] |
| **native_spend_cents** | **Integer** | Non-USD accounts only: total media spend in the period in the account&#39;s native currency cents. | [optional] |
| **days** | [**Array&lt;GetAdSpendStatement200ResponseAccountsInnerDaysInner&gt;**](GetAdSpendStatement200ResponseAccountsInnerDaysInner.md) |  |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetAdSpendStatement200ResponseAccountsInner.new(
  managed_ad_account_id: null,
  enrollment_id: null,
  spend_cents: null,
  fee_cents: null,
  account_currency: null,
  native_spend_cents: null,
  days: null
)
```

