# Zernio::WebhookPayloadManagedAdsVerification

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **state** | **String** |  | [optional] |
| **action** | **String** |  | [optional] |
| **action_url** | **String** | Where the end business acts: Google&#39;s verification link, or the Zernio dashboard page to upload documents. | [optional] |
| **documents** | **Array&lt;String&gt;** |  | [optional] |
| **deadline** | **Time** |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::WebhookPayloadManagedAdsVerification.new(
  state: null,
  action: null,
  action_url: null,
  documents: null,
  deadline: null
)
```

