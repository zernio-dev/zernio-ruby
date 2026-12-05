# Zernio::GetSurveyAnswers200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **from_date** | **Date** |  |  |
| **to_date** | **Date** |  |  |
| **answers** | [**Array&lt;GetSurveyAnswers200ResponseAnswersInner&gt;**](GetSurveyAnswers200ResponseAnswersInner.md) |  |  |
| **other** | [**GetSurveyAnswers200ResponseOther**](GetSurveyAnswers200ResponseOther.md) |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetSurveyAnswers200Response.new(
  from_date: null,
  to_date: null,
  answers: null,
  other: null
)
```

