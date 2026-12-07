# Zernio::GetAdBudget200ResponseAdBudgetAccountsInnerAllOfDailyBudgetLimit

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **applied_cents** | **Integer** | Daily budgets running on Google now, summed. | [optional] |
| **requested_cents** | **Integer** | Your own daily budgets, summed. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetAdBudget200ResponseAdBudgetAccountsInnerAllOfDailyBudgetLimit.new(
  applied_cents: null,
  requested_cents: null
)
```

