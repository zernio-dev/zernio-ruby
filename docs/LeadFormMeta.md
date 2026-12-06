# Zernio::LeadFormMeta

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **platform** | **String** |  | [optional] |
| **account_id** | **String** | The Zernio account id the request named. | [optional] |
| **page_id** | **String** | Meta only: the Facebook Page of the forms. | [optional] |
| **ad_account_id** | **String** | LinkedIn only: the ad account of the forms. | [optional] |
| **form_id** | **String** | Test leads only: the form the test lead was sent to. | [optional] |
| **last_updated** | **Time** |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::LeadFormMeta.new(
  platform: null,
  account_id: null,
  page_id: null,
  ad_account_id: null,
  form_id: null,
  last_updated: null
)
```

