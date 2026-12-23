# Zernio::CommerceMessageRefOneOf1

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** |  |  |
| **store_account_id** | **String** | Connected commerce store account ID (Shopify or WooCommerce). |  |
| **cart_id** | **String** | Cart ID from the store UCP cart endpoint. Zernio creates a checkout and renders a link card with the untouched checkoutUrl. |  |
| **cta_label** | **String** | Button label shown on the card (max 20 characters). | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CommerceMessageRefOneOf1.new(
  type: null,
  store_account_id: null,
  cart_id: null,
  cta_label: null
)
```

