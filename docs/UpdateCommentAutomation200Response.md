# Zernio::UpdateCommentAutomation200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **success** | **Boolean** |  | [optional] |
| **warnings** | **Array&lt;String&gt;** | Settings saved on the automation that will not take effect, such as actions.likeComment on Instagram, where Meta keeps liking comments in limited release. Present only when there is one. | [optional] |
| **automation** | [**UpdateCommentAutomation200ResponseAutomation**](UpdateCommentAutomation200ResponseAutomation.md) |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::UpdateCommentAutomation200Response.new(
  success: null,
  warnings: null,
  automation: null
)
```

