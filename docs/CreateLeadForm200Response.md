# Zernio::CreateLeadForm200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **String** |  | [optional] |
| **form** | [**ConnectTradeDeskAdsPartner200ResponseAdvertisersInner**](ConnectTradeDeskAdsPartner200ResponseAdvertisersInner.md) |  | [optional] |
| **meta** | [**LeadFormMeta**](LeadFormMeta.md) |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CreateLeadForm200Response.new(
  status: success,
  form: null,
  meta: null
)
```

