# Zernio::TrackingSiteAdAccountsInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | The connected ad platform account (&#x60;accountId&#x60; from the ad accounts list). |  |
| **ad_account_id** | **String** | &#x60;adAccountId&#x60; from the ad accounts list (null where it is null there). |  |
| **destination_id** | **String** | One of the ad account&#39;s &#x60;destinations&#x60;. Left out: its purchase destination, else one Zernio creates. | [optional] |
| **event_names** | **Array&lt;String&gt;** | Event names to forward; null or left out forwards every event. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::TrackingSiteAdAccountsInner.new(
  account_id: null,
  ad_account_id: null,
  destination_id: null,
  event_names: null
)
```

