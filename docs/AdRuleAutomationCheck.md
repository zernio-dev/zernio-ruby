# Zernio::AdRuleAutomationCheck

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **automation_id** | **String** |  |  |
| **checked_at** | **Time** |  |  |
| **outcome** | **String** |  |  |
| **evaluated** | **Integer** | Objects judged. |  |
| **old_numbers_from** | **Time** | When the numbers were last read from the ad network. Present only when that was over 24 hours before the check: such numbers count as unknown, except for a pause on spend, impressions or clicks already past their limit. | [optional] |
| **subjects** | [**Array&lt;AdRuleAutomationCheckSubjectsInner&gt;**](AdRuleAutomationCheckSubjectsInner.md) |  |  |
| **actions** | [**Array&lt;AdRuleAutomationCheckActionsInner&gt;**](AdRuleAutomationCheckActionsInner.md) |  |  |
| **notification** | [**AdRuleAutomationCheckNotification**](AdRuleAutomationCheckNotification.md) |  |  |
| **error** | **String** |  |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::AdRuleAutomationCheck.new(
  id: null,
  automation_id: null,
  checked_at: null,
  outcome: null,
  evaluated: null,
  old_numbers_from: null,
  subjects: null,
  actions: null,
  notification: null,
  error: null
)
```

