# Zernio::CreateHostedTopup200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **topup_id** | **String** |  |  |
| **status** | **String** |  |  |
| **page_url** | **String** | Stripe&#39;s page to pay on. Null once the top-up is credited, or while its invoice is still being made. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CreateHostedTopup200Response.new(
  topup_id: null,
  status: null,
  page_url: null
)
```

