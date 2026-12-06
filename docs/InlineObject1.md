# Zernio::InlineObject1

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **validate_only** | **Boolean** | Always true. |  |
| **results** | [**Array&lt;AdValidationResultResultsInner&gt;**](AdValidationResultResultsInner.md) |  |  |
| **message** | **String** |  |  |
| **ignored_fields** | **Array&lt;String&gt;** | Request fields this endpoint does not accept, top level or per creative (as &#x60;creatives[1].bodies&#x60;). Nothing is applied from them. | [optional] |
| **warnings** | **Array&lt;String&gt;** | Present with &#x60;ignoredFields&#x60; and names the ignored fields. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::InlineObject1.new(
  validate_only: null,
  results: null,
  message: null,
  ignored_fields: null,
  warnings: null
)
```

