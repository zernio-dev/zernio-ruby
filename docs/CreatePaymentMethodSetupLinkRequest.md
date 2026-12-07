# Zernio::CreatePaymentMethodSetupLinkRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **make_default** | **Boolean** | Make the new card the default one. False keeps the current default and saves the new card as a backup. | [optional][default to true] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CreatePaymentMethodSetupLinkRequest.new(
  make_default: null
)
```

