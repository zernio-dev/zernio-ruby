# Zernio::GetAdSpendStatement200ResponseAccountsInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **managed_ad_account_id** | **String** |  |  |
| **enrollment_id** | **String** | The business the account was opened for. |  |
| **spend_cents** | **Integer** |  |  |
| **fee_cents** | **Integer** |  |  |
| **days** | [**Array&lt;GetAdSpendStatement200ResponseAccountsInnerDaysInner&gt;**](GetAdSpendStatement200ResponseAccountsInnerDaysInner.md) |  |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetAdSpendStatement200ResponseAccountsInner.new(
  managed_ad_account_id: null,
  enrollment_id: null,
  spend_cents: null,
  fee_cents: null,
  days: null
)
```

