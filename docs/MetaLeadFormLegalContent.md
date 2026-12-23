# Zernio::MetaLeadFormLegalContent

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  | [optional] |
| **privacy_policy** | [**MetaLeadFormLegalContentPrivacyPolicy**](MetaLeadFormLegalContentPrivacyPolicy.md) |  | [optional] |
| **custom_disclaimer** | **Object** | The disclaimer set on create with &#x60;platformSpecificData.customDisclaimer&#x60;, or in the Meta form builder. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::MetaLeadFormLegalContent.new(
  id: null,
  privacy_policy: null,
  custom_disclaimer: null
)
```

