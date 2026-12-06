# Zernio::GetAutomationCatalog200ResponseSubjectsInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **each** | **String** |  | [optional] |
| **platforms** | **Array&lt;String&gt;** |  | [optional] |
| **compare_to** | **Array&lt;String&gt;** | The only baselines a condition on this subject may compare with, when it is restricted (keyword and search-term rules compare with their campaign). | [optional] |
| **metrics** | [**Array&lt;GetAutomationCatalog200ResponseSubjectsInnerMetricsInner&gt;**](GetAutomationCatalog200ResponseSubjectsInnerMetricsInner.md) |  | [optional] |
| **steps** | [**Array&lt;GetAutomationCatalog200ResponseSubjectsInnerStepsInner&gt;**](GetAutomationCatalog200ResponseSubjectsInnerStepsInner.md) |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetAutomationCatalog200ResponseSubjectsInner.new(
  each: null,
  platforms: null,
  compare_to: null,
  metrics: null,
  steps: null
)
```

