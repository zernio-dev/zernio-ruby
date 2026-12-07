# Zernio::LinkTrackingSiteAdAccount201Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **rule_id** | **String** | The forwarding rule id. |  |
| **destination** | [**ListTrackingSiteAdAccounts200ResponseAdAccountsInnerDestinationsInner**](ListTrackingSiteAdAccounts200ResponseAdAccountsInnerDestinationsInner.md) |  |  |
| **tracking_tag_problem** | **String** | Only when the destination needs a tracking tag Zernio could not set up. The rule is saved, but its events fail until the tag exists. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::LinkTrackingSiteAdAccount201Response.new(
  rule_id: null,
  destination: null,
  tracking_tag_problem: null
)
```

