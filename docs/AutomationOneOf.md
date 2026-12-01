# Zernio::AutomationOneOf

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  |  |
| **status** | **String** | Only a sequence or a flow can be a draft. |  |
| **trigger** | [**AutomationScheduleTrigger**](AutomationScheduleTrigger.md) |  |  |
| **subjects** | [**AutomationSubjects**](AutomationSubjects.md) |  |  |
| **conditions** | [**AdRuleConditions**](AdRuleConditions.md) |  |  |
| **alert** | [**AutomationAlert**](AutomationAlert.md) |  | [optional] |
| **steps** | [**Array&lt;AutomationStep&gt;**](AutomationStep.md) |  |  |
| **limits** | [**AutomationLimits**](AutomationLimits.md) |  | [optional] |
| **id** | **String** |  |  |
| **kind** | **String** |  |  |
| **version** | **String** | Send it back as &#x60;If-Match&#x60; when editing, so an edit made after someone else saved is refused. |  |
| **last_check_at** | **Time** | Null until an ad rule first checks. Always null for every other kind; the checks of event and scheduled automations list when they ran. |  |
| **next_check_at** | **Time** | Null while paused. Always null for every kind but ad rules. |  |
| **created_at** | **Time** |  |  |
| **updated_at** | **Time** |  |  |
| **template** | [**AutomationRecordTemplate**](AutomationRecordTemplate.md) |  | [optional] |
| **graph** | [**AutomationGraph**](AutomationGraph.md) |  | [optional] |
| **timezone** | **String** | The IANA timezone &#x60;trigger.times&#x60; and &#x60;trigger.quietHours&#x60; run in. &#x60;UTC&#x60; when the ad account has no stored timezone. Null when the trigger has neither (an interval alone). |  |
| **timezone_source** | **String** | &#x60;ad_account&#x60; when &#x60;timezone&#x60; is the ad account&#39;s own timezone, &#x60;default_utc&#x60; when the ad account has none stored so the schedule runs in UTC. Null with a null &#x60;timezone&#x60;. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::AutomationOneOf.new(
  name: null,
  status: null,
  trigger: null,
  subjects: null,
  conditions: null,
  alert: null,
  steps: null,
  limits: null,
  id: null,
  kind: null,
  version: null,
  last_check_at: null,
  next_check_at: null,
  created_at: null,
  updated_at: null,
  template: null,
  graph: null,
  timezone: America/Los_Angeles,
  timezone_source: null
)
```

