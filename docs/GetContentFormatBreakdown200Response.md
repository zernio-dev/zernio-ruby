# Zernio::GetContentFormatBreakdown200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **success** | **Boolean** |  |  |
| **formats** | [**Array&lt;GetContentFormatBreakdown200ResponseFormatsInner&gt;**](GetContentFormatBreakdown200ResponseFormatsInner.md) |  |  |
| **overall** | [**GetContentFormatBreakdown200ResponseOverall**](GetContentFormatBreakdown200ResponseOverall.md) |  |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetContentFormatBreakdown200Response.new(
  success: true,
  formats: null,
  overall: null
)
```

