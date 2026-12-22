# Zernio::ListTrackingSiteAdAccounts200ResponseAdAccountsInnerRulesInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The forwarding rule id. |  |
| **destination_id** | **String** |  |  |
| **event_names** | **Array&lt;String&gt;** | Null forwards every event. |  |
| **sources** | **Array&lt;String&gt;** | Null forwards events from every source. |  |
| **site_ids** | **Array&lt;String&gt;** | Null forwards events from every website of the profile. |  |
| **event_values** | [**Hash&lt;String, ForwardingRuleEventValue&gt;**](ForwardingRuleEventValue.md) | The value this destination gets for each event name, keyed by the name as received (before &#x60;eventNameMap&#x60; renames it), such as a &#x60;Lead&#x60; worth 20 EUR and a &#x60;QualifiedLead&#x60; worth 150 EUR. An event listed here ignores &#x60;valueOverride&#x60;; events not listed keep it.  The dashboard&#39;s Value sent section (Ads, Conversions, a destination) sets this map. |  |
| **excluded_user_fields** | **Array&lt;String&gt;** | The event&#39;s &#x60;user&#x60; fields this destination never gets, such as &#x60;email&#x60;. The event is stored, and sent to other rules, with them.  Fewer fields mean fewer matches, and a platform refuses an event left with nothing it can match. Click ids, the page URL, and fields you put in &#x60;platformData&#x60; are sent as they are. | [optional] |
| **event_name_map** | **Hash&lt;String, String&gt;** | Renames: the event name as received, mapped to the name the destination gets. Null renames nothing. | [optional] |
| **value_condition** | [**ForwardingRuleValueCondition**](ForwardingRuleValueCondition.md) |  | [optional] |
| **value_override** | [**ForwardingRuleValueOverride**](ForwardingRuleValueOverride.md) |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ListTrackingSiteAdAccounts200ResponseAdAccountsInnerRulesInner.new(
  id: null,
  destination_id: null,
  event_names: null,
  sources: null,
  site_ids: null,
  event_values: {Lead&#x3D;{mode&#x3D;fixed, amount&#x3D;20, currency&#x3D;EUR}, QualifiedLead&#x3D;{mode&#x3D;fixed, amount&#x3D;150, currency&#x3D;EUR}, Purchase&#x3D;{mode&#x3D;original}},
  excluded_user_fields: null,
  event_name_map: null,
  value_condition: null,
  value_override: null
)
```

