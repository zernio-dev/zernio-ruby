# Zernio::GetAdBudget200ResponseAdBudget

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **state** | **String** | &#x60;not_enrolled&#x60; before applying, &#x60;in_review&#x60; while the application is reviewed, &#x60;rejected&#x60;, then &#x60;active&#x60;, &#x60;low&#x60; (the balance runs out soon), &#x60;empty&#x60; (nothing left) or &#x60;paused&#x60; (an account is paused for the budget). |  |
| **currency** | **String** |  |  |
| **balance_cents** | **Integer** | The balance available, in cents. Negative while something is owed. |  |
| **owed_cents** | **Integer** | What the balance is below zero (usually ad spend reported late); the next top-up pays it first. 0 when nothing is owed. |  |
| **owed_explanation** | **String** | The sentence to show while something is owed. |  |
| **total_balance_cents** | **Integer** | The whole balance, as Billing shows it: balanceCents plus promo and bonus credit, less usage not posted yet. Absent before billing is set up. | [optional] |
| **credit_cents** | **Integer** | Promo and bonus credit in totalBalanceCents. Ad spend never uses it; only balanceCents pays ads. 0 when there is none. | [optional] |
| **internal_billing** | **Boolean** | True for a Zernio internal-testing workspace, whose ads are not paid from the balance. | [optional] |
| **ads_ever_spent** | **Boolean** | Whether these ad accounts by Zernio have spent anything yet. False for new accounts with no spend. | [optional] |
| **negative_breakdown** | [**GetAdBudget200ResponseAdBudgetNegativeBreakdown**](GetAdBudget200ResponseAdBudgetNegativeBreakdown.md) |  | [optional] |
| **fee_bps** | **Integer** | The Zernio fee on media spend, in basis points. Current managed ad spend has no platform fee. |  |
| **spend_today_cents** | **Integer** |  |  |
| **fee_today_cents** | **Integer** |  |  |
| **spend_month_cents** | **Integer** |  |  |
| **fee_month_cents** | **Integer** |  |  |
| **runway_days** | **Integer** | Whole days of spend the balance covers at the last 7 days&#39; rate. Null without spend. |  |
| **low_balance** | **String** | &#x60;low&#x60; under 2 days of spend, &#x60;critical&#x60; under 6 hours. |  |
| **runs_above_cents** | **Integer** | Ads run only while the balance is above this, in cents. At or under it, Zernio pauses ads at the next spend check. It comes from the spend guard and rises with fast spend or a large past balance. Null when the balance does not pay ads. |  |
| **resumes_above_cents** | **Integer** | Ads Zernio paused for the balance switch back on once it is above this, in cents. On Google accounts it equals &#x60;runsAboveCents&#x60;; elsewhere it is about twice it. Null when the balance does not pay the ads. |  |
| **full_speed_above_cents** | **Integer** | Google: above this balance, in cents, your campaigns run at your own daily budgets. Under it, Zernio lowers them on Google so a day at twice the budget plus the fee fits the balance. Null where Zernio does not size budgets. | [optional] |
| **first_ad_runs_above_cents** | **Integer** | Google, before any campaign has a budget: the balance, in cents, above which a first $1/day ad runs. Null otherwise. | [optional] |
| **live_daily_budget_cents** | **Integer** | Google: the sum of the daily budgets that can deliver now on your accounts by Zernio, in cents before the fee, as they run on Google. The runway counts at least this plus the fee a day. 0 when none are known (Meta, or not synced yet). | [optional] |
| **enrollment** | [**GetAdBudget200ResponseAdBudgetEnrollment**](GetAdBudget200ResponseAdBudgetEnrollment.md) |  |  |
| **accounts** | [**Array&lt;GetAdBudget200ResponseAdBudgetAccountsInner&gt;**](GetAdBudget200ResponseAdBudgetAccountsInner.md) |  |  |
| **pagination** | [**GetManagedAdsEnrollment200ResponsePagination**](GetManagedAdsEnrollment200ResponsePagination.md) |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetAdBudget200ResponseAdBudget.new(
  state: null,
  currency: null,
  balance_cents: null,
  owed_cents: null,
  owed_explanation: null,
  total_balance_cents: null,
  credit_cents: null,
  internal_billing: null,
  ads_ever_spent: null,
  negative_breakdown: null,
  fee_bps: null,
  spend_today_cents: null,
  fee_today_cents: null,
  spend_month_cents: null,
  fee_month_cents: null,
  runway_days: null,
  low_balance: null,
  runs_above_cents: null,
  resumes_above_cents: null,
  full_speed_above_cents: null,
  first_ad_runs_above_cents: null,
  live_daily_budget_cents: null,
  enrollment: null,
  accounts: null,
  pagination: null
)
```

