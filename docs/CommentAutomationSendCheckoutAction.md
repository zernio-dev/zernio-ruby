# Zernio::CommentAutomationSendCheckoutAction

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **store_account_id** | **String** | Connected commerce store account ID (Shopify or WooCommerce) on the same profile. |  |
| **product_id** | **String** | Product ID from the connected store. |  |
| **variant_id** | **String** | Optional variant ID. Defaults to the product&#39;s first available variant. | [optional] |
| **quantity** | **Integer** | Quantity to add to the checkout cart. | [optional][default to 1] |
| **button_label** | **String** | Checkout button label on the DM card (max 20 characters, defaults to Checkout). | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CommentAutomationSendCheckoutAction.new(
  store_account_id: null,
  product_id: null,
  variant_id: null,
  quantity: null,
  button_label: null
)
```

