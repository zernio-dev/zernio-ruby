# Zernio::CommerceMessageRefOneOf2

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** |  |  |
| **store_account_id** | **String** | Connected commerce store account ID (Shopify or WooCommerce). |  |
| **cart_id** | **String** | Cart ID to convert into a checkout when checkoutUrl is not already provided. | [optional] |
| **checkout_id** | **String** | Optional checkout identifier from the store. | [optional] |
| **checkout_url** | **String** | Direct checkout or continue URL returned by the store. Sent verbatim, never rewritten or wrapped. | [optional] |
| **title** | **String** | Optional card headline (max 80 characters). | [optional] |
| **subtitle** | **String** | Optional card subtitle or total summary (max 80 characters). | [optional] |
| **image_url** | **String** | Optional product or checkout header image URL. | [optional] |
| **cta_label** | **String** | Button label shown on the card (max 20 characters). | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CommerceMessageRefOneOf2.new(
  type: null,
  store_account_id: null,
  cart_id: null,
  checkout_id: null,
  checkout_url: null,
  title: null,
  subtitle: null,
  image_url: null,
  cta_label: null
)
```

