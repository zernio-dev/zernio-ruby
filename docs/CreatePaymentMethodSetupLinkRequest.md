# Zernio::CreatePaymentMethodSetupLinkRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **make_default** | **Boolean** | Make the new card the default one. False keeps the current default and saves the new card as a backup. | [optional][default to true] |
| **success_url** | **String** | HTTPS URL where Stripe sends the person after saving a card. Defaults to the Zernio Billing page. Supports Stripe&#39;s &#x60;{CHECKOUT_SESSION_ID}&#x60; placeholder. | [optional] |
| **cancel_url** | **String** | HTTPS URL where Stripe sends the person if they cancel without saving a card. Defaults to the Zernio Billing page. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CreatePaymentMethodSetupLinkRequest.new(
  make_default: null,
  success_url: null,
  cancel_url: null
)
```

