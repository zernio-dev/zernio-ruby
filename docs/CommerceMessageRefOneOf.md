# Zernio::CommerceMessageRefOneOf

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** |  |  |
| **store_account_id** | **String** | Connected commerce store account ID (Shopify or WooCommerce). |  |
| **product_id** | **String** | Single product ID from the connected store. Mutually exclusive with productIds. | [optional] |
| **product_ids** | **Array&lt;String&gt;** | Up to 10 product IDs for a WhatsApp product_list or carousel, or an Instagram/Facebook link-card carousel. Mutually exclusive with productId. | [optional] |
| **variant_id** | **String** | Optional variant ID for single-product sends. Defaults to the first available variant. | [optional] |
| **quantity** | **Integer** | Quantity used when creating a checkout for a single product (defaults to 1). | [optional] |
| **create_checkout** | **Boolean** | When true on a single-product send, creates a live cart and checkout and links directly to the untouched checkoutUrl. | [optional] |
| **header_text** | **String** | WhatsApp product_list header text (max 60 characters). | [optional] |
| **section_title** | **String** | WhatsApp product_list section title (max 24 characters). | [optional] |
| **cta_label** | **String** | Button label shown on the card (max 20 characters). | [optional] |
| **catalog_id** | **String** | WhatsApp only: Meta Commerce Catalog ID linked to the WABA. When omitted, Zernio matches catalogs synced from the store and linked to the WABA. | [optional] |
| **prefer_native_catalog** | **Boolean** | WhatsApp only: when true, renders a native product or product_list message when a Meta catalog is linked; set false to always render a cta_url card. | [optional][default to true] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CommerceMessageRefOneOf.new(
  type: null,
  store_account_id: null,
  product_id: null,
  product_ids: null,
  variant_id: null,
  quantity: null,
  create_checkout: null,
  header_text: null,
  section_title: null,
  cta_label: null,
  catalog_id: null,
  prefer_native_catalog: null
)
```

