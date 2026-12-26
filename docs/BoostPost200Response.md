# Zernio::BoostPost200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **validate_only** | **Boolean** | Always true in a validate-only response. | [optional] |
| **results** | [**Array&lt;BoostPost200ResponseResultsInner&gt;**](BoostPost200ResponseResultsInner.md) |  | [optional] |
| **message** | **String** |  | [optional] |
| **ignored_fields** | **Array&lt;String&gt;** | Top-level request fields this endpoint does not accept. Nothing is applied from them. | [optional] |
| **warnings** | **Array&lt;String&gt;** | Present with &#x60;ignoredFields&#x60; and names the ignored fields. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::BoostPost200Response.new(
  validate_only: null,
  results: null,
  message: null,
  ignored_fields: null,
  warnings: null
)
```

