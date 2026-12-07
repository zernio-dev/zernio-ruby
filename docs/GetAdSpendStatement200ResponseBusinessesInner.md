# Zernio::GetAdSpendStatement200ResponseBusinessesInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **enrollment_id** | **String** | Null for accounts that name no business. |  |
| **legal_name** | **String** |  |  |
| **spend_cents** | **Integer** |  |  |
| **fee_cents** | **Integer** |  |  |
| **managed_ad_account_ids** | **Array&lt;String&gt;** |  |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetAdSpendStatement200ResponseBusinessesInner.new(
  enrollment_id: null,
  legal_name: null,
  spend_cents: null,
  fee_cents: null,
  managed_ad_account_ids: null
)
```

