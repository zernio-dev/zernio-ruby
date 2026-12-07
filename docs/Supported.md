# Zernio::Supported

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **supported** | **Boolean** | Always &#x60;true&#x60;. |  |
| **apply_url** | **String** | The DNS provider&#39;s page that adds the record once the domain&#39;s owner approves it. |  |
| **provider_name** | **String** | The DNS provider, such as &#x60;Cloudflare&#x60;. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::Supported.new(
  supported: null,
  apply_url: null,
  provider_name: null
)
```

