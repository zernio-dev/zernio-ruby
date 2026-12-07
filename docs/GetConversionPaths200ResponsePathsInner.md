# Zernio::GetConversionPaths200ResponsePathsInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **steps** | **Array&lt;String&gt;** | Each touch as its kind, &#x60;kind:platform&#x60; when it named a campaign, or &#x60;ai_assistant:&lt;assistant&gt;&#x60; for a visit an AI assistant sent (&#x60;ai_assistant:chatgpt&#x60;). | [optional] |
| **conversions** | **Integer** |  | [optional] |
| **sales** | **Integer** | How many were purchases. | [optional] |
| **revenue** | **Float** | The value of the purchases, as sent. | [optional] |
| **avg_days** | **Float** | Average days from the first touch to the conversion. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetConversionPaths200ResponsePathsInner.new(
  steps: [&quot;ai_assistant:chatgpt&quot;,&quot;organic_search&quot;,&quot;lead_form:facebook&quot;],
  conversions: null,
  sales: null,
  revenue: null,
  avg_days: null
)
```

