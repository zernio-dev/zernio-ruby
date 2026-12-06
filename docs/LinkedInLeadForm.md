# Zernio::LinkedInLeadForm

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | [**LinkedInLeadFormId**](LinkedInLeadFormId.md) |  |  |
| **owner** | [**LinkedInLeadFormOwner**](LinkedInLeadFormOwner.md) |  |  |
| **name** | **String** |  |  |
| **state** | **String** | One of DRAFT, PUBLISHED or ARCHIVED. |  |
| **version_tag** | **String** |  | [optional] |
| **creation_locale** | [**LinkedInLeadFormPlatformDataLocale**](LinkedInLeadFormPlatformDataLocale.md) |  | [optional] |
| **content** | **Object** | The form&#39;s questions, legal disclaimer and post-submission page, in LinkedIn&#39;s shape. | [optional] |
| **hidden_fields** | **Array&lt;Object&gt;** |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::LinkedInLeadForm.new(
  id: null,
  owner: null,
  name: null,
  state: null,
  version_tag: null,
  creation_locale: null,
  content: null,
  hidden_fields: null
)
```

