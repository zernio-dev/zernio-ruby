# Zernio::InlineObject10

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **error** | **String** | Human-readable error message. |  |
| **code** | **String** |  |  |
| **billing_url** | **String** | Only with &#x60;PAYMENT_REQUIRED&#x60;: the billing page where the overdue bill is paid. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::InlineObject10.new(
  error: null,
  code: null,
  billing_url: null
)
```

