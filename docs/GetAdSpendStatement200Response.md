# Zernio::GetAdSpendStatement200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **currency** | **String** |  |  |
| **from** | **Time** |  |  |
| **to** | **Time** |  |  |
| **fee_bps** | **Integer** | The Zernio fee on media spend, in basis points. Current managed ad spend has no platform fee. |  |
| **spend_cents** | **Integer** | Media spend charged in the period. |  |
| **fee_cents** | **Integer** | Zernio fee charged in the period. |  |
| **accounts** | [**Array&lt;GetAdSpendStatement200ResponseAccountsInner&gt;**](GetAdSpendStatement200ResponseAccountsInner.md) |  |  |
| **businesses** | [**Array&lt;GetAdSpendStatement200ResponseBusinessesInner&gt;**](GetAdSpendStatement200ResponseBusinessesInner.md) | The same charges added up per business (application): one balance pays for every business of the workspace. |  |
| **owed_currency** | **String** | Only with &#x60;currency: usd&#x60;. | [optional] |
| **owed_cents** | **Integer** | Only with &#x60;currency: usd&#x60;: what the balance is below zero now. | [optional] |
| **owed_explanation** | **String** | Only with &#x60;currency: usd&#x60;: the sentence to show while something is owed. | [optional] |
| **pagination** | [**GetManagedAdsEnrollment200ResponsePagination**](GetManagedAdsEnrollment200ResponsePagination.md) |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetAdSpendStatement200Response.new(
  currency: null,
  from: null,
  to: null,
  fee_bps: null,
  spend_cents: null,
  fee_cents: null,
  accounts: null,
  businesses: null,
  owed_currency: null,
  owed_cents: null,
  owed_explanation: null,
  pagination: null
)
```

