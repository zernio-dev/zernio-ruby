# Zernio::WebhookPayloadLeadAccount

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Zernio id of what received the lead: the connected account (the Facebook account owning the Page, or the Google Ads, LinkedIn Ads or TikTok Ads connection), or for a web lead the tracking site, or the profile for POST /v1/leads. |  |
| **account_id** | **String** | Account ID (same as id); canonical field for account filtering. | [optional] |
| **platform** | **String** | The connection platform behind &#x60;account.id&#x60;: &#x60;facebook&#x60; (Meta), &#x60;googleads&#x60;, &#x60;linkedinads&#x60;, &#x60;tiktokads&#x60;, or &#x60;web&#x60; for a tracked website form or POST /v1/leads. |  |
| **profile_id** | **String** | Profile ID of the account that received the lead. Null when the lead has no profile on record. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::WebhookPayloadLeadAccount.new(
  id: null,
  account_id: null,
  platform: null,
  profile_id: null
)
```

