# Zernio::StartManagedMerchantCenterRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **website_url** | **String** | Your store&#39;s website. |  |
| **store_account_id** | **String** | A Shopify or WooCommerce store connected in the account&#39;s workspace. | [optional] |
| **feed_url** | **String** | A product feed URL. | [optional] |
| **content_language** | **String** | Two-letter ISO 639-1 language of the products. | [optional][default to &#39;en&#39;] |
| **target_countries** | **Array&lt;String&gt;** | Two-letter countries the products are sold in. The first is the feed label. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::StartManagedMerchantCenterRequest.new(
  website_url: null,
  store_account_id: null,
  feed_url: null,
  content_language: null,
  target_countries: null
)
```

