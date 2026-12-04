# Zernio::ManagedMerchantCenterVerification

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **meta_tag** | **String** | The meta tag to add to the website&#39;s home page. | [optional] |
| **dns_txt** | **String** | The DNS TXT record to add to the website&#39;s domain. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ManagedMerchantCenterVerification.new(
  meta_tag: null,
  dns_txt: null
)
```

