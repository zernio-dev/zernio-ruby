# Zernio::ManagedPageConnection

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **String** | &#x60;approved&#x60; once ads can run as the Page; &#x60;pending&#x60; with the step left in &#x60;nextAction&#x60;. |  |
| **page_id** | **String** |  |  |
| **instagram_account_id** | **String** | The Instagram account linked to the Page, when there is one. |  |
| **waiting_for** | **String** | What a &#x60;pending&#x60; share waits for. Null otherwise. |  |
| **next_action** | [**ManagedPageConnectionNextAction**](ManagedPageConnectionNextAction.md) |  |  |
| **failure_reason** | **String** |  |  |
| **approved_at** | **Time** |  |  |
| **checked_at** | **Time** |  |  |
| **picked_automatically** | **Boolean** | Zernio chose the Page (the only one connected, or the one the account posts as most) rather than you naming it. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ManagedPageConnection.new(
  status: null,
  page_id: null,
  instagram_account_id: null,
  waiting_for: null,
  next_action: null,
  failure_reason: null,
  approved_at: null,
  checked_at: null,
  picked_automatically: null
)
```

