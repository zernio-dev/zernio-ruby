# Zernio::UpdateAdSet200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **validate_only** | **Boolean** | Present and true when the request was sent with validateOnly: nothing was changed. The other fields of a real update are then absent. | [optional] |
| **results** | [**Array&lt;AdWriteValidationResult&gt;**](AdWriteValidationResult.md) | validateOnly only: one entry, the object Meta validated. | [optional] |
| **message** | **String** | validateOnly only: what was validated. | [optional] |
| **budget** | [**AdBudget**](AdBudget.md) |  | [optional] |
| **budget_level** | **String** |  | [optional] |
| **status** | **String** | As in PUT /v1/ads/ad-sets/{adSetId}/status: delivery derived from the switches read back. | [optional] |
| **platform_ad_set_status** | **String** | The ad set&#39;s status read back from the platform, as in PUT /v1/ads/ad-sets/{adSetId}/status (Meta returns the ad set&#39;s effective_status, Reddit the ad group&#39;s configured_status); null when it could not be read. | [optional] |
| **platform_campaign_status** | **String** |  | [optional] |
| **status_read_at** | **Time** |  | [optional] |
| **status_updated** | **Integer** | 1 when the ad set&#39;s switch was written. | [optional] |
| **status_skipped** | **Integer** | 1 when a live read showed it already in the requested state. | [optional] |
| **status_skipped_reasons** | **Array&lt;String&gt;** |  | [optional] |
| **bid_strategy** | [**BidStrategy**](BidStrategy.md) |  | [optional] |
| **bid_amount** | **Float** |  | [optional] |
| **roas_average_floor** | **Float** |  | [optional] |
| **platform_specific_data** | **Object** |  | [optional] |
| **targeting** | **Object** | Present when &#x60;placements&#x60; or &#x60;targeting&#x60; was sent. The ad set&#39;s full targeting as written, in the platform&#39;s own vocabulary (Meta or Reddit snake_case). Stored as the ad set&#39;s &#x60;targeting&#x60;.  - Meta stores the same object on its ads. - Reddit stores it on its ads in the create vocabulary (&#x60;countries&#x60;, &#x60;communities&#x60;, ...), as GET /v1/ads/ad-sets/{adSetId}/targeting returns it. | [optional] |
| **start_date** | **String** | Reddit: the start_time written, a UTC instant. Present when &#x60;startDate&#x60; was sent. | [optional] |
| **end_date** | **String** | Reddit: the end_time written, a UTC instant, or null when the end date was removed. Present when &#x60;endDate&#x60; was sent. | [optional] |
| **name** | **String** | The new ad set name. Present when &#x60;name&#x60; was sent. | [optional] |
| **value_rule_set_id** | **String** | Meta only. The value rule set attached. Present when &#x60;valueRuleSetId&#x60; was sent. | [optional] |
| **value_rules_applied** | **Boolean** | Meta only. Whether value rules apply to the ad set. Present when &#x60;valueRulesApplied&#x60; was sent. | [optional] |
| **smart_targeting** | **Hash&lt;String, Object&gt;** | TikTok only. The smart targeting switches written. Present when &#x60;smartTargeting&#x60; was sent. | [optional] |
| **placements** | **Object** |  | [optional] |
| **dsa_beneficiary** | **String** | Meta only. The beneficiary written. Present when &#x60;dsaBeneficiary&#x60; was sent. | [optional] |
| **dsa_payor** | **String** | Meta only. The payor written. Present when &#x60;dsaPayor&#x60; was sent. | [optional] |
| **regional_regulated_categories** | **Array&lt;String&gt;** | Meta only. The regional regulated categories written. Present when sent. | [optional] |
| **regional_regulation_identities** | **Hash&lt;String, String&gt;** | Meta only. The regional regulation identities written. Present when sent. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::UpdateAdSet200Response.new(
  validate_only: null,
  results: null,
  message: null,
  budget: null,
  budget_level: null,
  status: null,
  platform_ad_set_status: null,
  platform_campaign_status: null,
  status_read_at: null,
  status_updated: null,
  status_skipped: null,
  status_skipped_reasons: null,
  bid_strategy: null,
  bid_amount: null,
  roas_average_floor: null,
  platform_specific_data: null,
  targeting: null,
  start_date: null,
  end_date: null,
  name: null,
  value_rule_set_id: null,
  value_rules_applied: null,
  smart_targeting: null,
  placements: null,
  dsa_beneficiary: null,
  dsa_payor: null,
  regional_regulated_categories: null,
  regional_regulation_identities: null
)
```

