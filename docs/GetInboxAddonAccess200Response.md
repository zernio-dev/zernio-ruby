# Zernio::GetInboxAddonAccess200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **has_access** | **Boolean** |  |  |
| **required** | **Boolean** | The opposite of &#x60;hasAccess&#x60;: the add-on is needed. |  |
| **reason** | **String** | Why there is no access. Absent when &#x60;hasAccess&#x60; is true. | [optional] |
| **can_add_to_subscription** | **Boolean** | The caller has a paid subscription the add-on can be added to. |  |
| **is_app_sumo_user** | **Boolean** |  |  |
| **app_sumo_tier** | [**GetAnalyticsAddonAccess200ResponseAppSumoTier**](GetAnalyticsAddonAccess200ResponseAppSumoTier.md) |  |  |
| **trial_available** | **Boolean** | A free trial of the add-on can still be started. |  |
| **subscription** | [**GetInboxAddonAccess200ResponseSubscription**](GetInboxAddonAccess200ResponseSubscription.md) |  | [optional] |
| **plan** | [**GetAnalyticsAddonAccess200ResponsePlan**](GetAnalyticsAddonAccess200ResponsePlan.md) |  |  |
| **inbox** | [**GetAnalyticsAddonAccess200ResponseAnalytics**](GetAnalyticsAddonAccess200ResponseAnalytics.md) |  |  |
| **inherited_from_root_user** | **Boolean** | Access comes from the team or workspace owner. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetInboxAddonAccess200Response.new(
  has_access: null,
  required: null,
  reason: null,
  can_add_to_subscription: null,
  is_app_sumo_user: null,
  app_sumo_tier: null,
  trial_available: null,
  subscription: null,
  plan: null,
  inbox: null,
  inherited_from_root_user: null
)
```

