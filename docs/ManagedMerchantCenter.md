# Zernio::ManagedMerchantCenter

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **merchant_id** | **String** |  |  |
| **website_url** | **String** |  |  |
| **status** | **String** | &#x60;verify_website&#x60; until the website carries the meta tag or the DNS record, &#x60;linking&#x60; while Zernio finishes the setup, &#x60;ready&#x60; once products can be advertised. |  |
| **verification** | [**ManagedMerchantCenterVerification**](ManagedMerchantCenterVerification.md) |  |  |
| **feed_url** | **String** | Where Merchant Center reads the products. |  |
| **last_error** | **String** |  |  |
| **one_click** | [**ManagedMerchantCenterOneClick**](ManagedMerchantCenterOneClick.md) |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ManagedMerchantCenter.new(
  merchant_id: null,
  website_url: null,
  status: null,
  verification: null,
  feed_url: null,
  last_error: null,
  one_click: null
)
```

