# Zernio::CheckTrackingSiteTag200ResponseFailure

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **reason** | **String** | &#x60;status&#x60;: the page answered with an error status. &#x60;timeout&#x60;: no answer within 8 seconds. &#x60;off-site-redirect&#x60;: the page redirects to another domain. &#x60;unreachable&#x60;: no answer at all. |  |
| **status** | **Integer** | The HTTP status for &#x60;status&#x60;. |  |
| **redirect_host** | **String** | The host the page redirects to for &#x60;off-site-redirect&#x60;. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CheckTrackingSiteTag200ResponseFailure.new(
  reason: null,
  status: null,
  redirect_host: null
)
```

