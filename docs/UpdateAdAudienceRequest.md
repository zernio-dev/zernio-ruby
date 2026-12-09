# Zernio::UpdateAdAudienceRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **stage** | **Boolean** | Send true to store this write as a staged change instead of applying it. The response is &#x60;202&#x60; with the change, and POST /v1/ads/changes/{changeId}/confirm applies it later. Cannot be combined with &#x60;validateOnly&#x60;. | [optional] |
| **name** | **String** |  | [optional] |
| **description** | **String** |  | [optional] |
| **spec** | [**TargetingSpec**](TargetingSpec.md) | Full replacement for the stored targeting spec. | [optional] |
| **url_contains** | [**UpdateAdAudienceRequestUrlContains**](UpdateAdAudienceRequestUrlContains.md) |  | [optional] |
| **retention_days** | **Integer** | Google Ads website (rule-based) lists only, 1 to 540. How many days a visitor stays in the list. Omit it or send null to keep the window.  An audience read with GET can be sent back as the body: its stored value, sent with name or description, is ignored as before unless it is a new window of a Google website list. | [optional] |
| **combined_list_rules** | [**Array&lt;UpdateAdAudienceRequestCombinedListRulesInner&gt;**](UpdateAdAudienceRequestCombinedListRulesInner.md) | Google Ads combined (logical) lists only. The full new set of rules; a person who matches every rule is a member. To take a list out, send the rules without it. | [optional] |
| **membership_status** | **String** | Google Ads user lists only. &#x60;closed&#x60; stops the list from gaining members and from being used for targeting; &#x60;open&#x60; reopens it. The reversible alternative to a delete. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::UpdateAdAudienceRequest.new(
  stage: null,
  name: null,
  description: null,
  spec: null,
  url_contains: null,
  retention_days: null,
  combined_list_rules: null,
  membership_status: null
)
```

