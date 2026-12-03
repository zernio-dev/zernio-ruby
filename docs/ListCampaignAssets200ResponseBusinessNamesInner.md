# Zernio::ListCampaignAssets200ResponseBusinessNamesInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **primary_status** | **String** | Serving state of the campaign link (&#x60;campaign_asset.primary_status&#x60;): ELIGIBLE, LIMITED, NOT_ELIGIBLE, PENDING, PAUSED, REMOVED or UNKNOWN. | [optional] |
| **primary_status_reasons** | **Array&lt;String&gt;** | Why it is not serving at full capacity (&#x60;campaign_asset.primary_status_reasons&#x60;): ASSET_UNDER_REVIEW, ASSET_DISAPPROVED, ASSET_APPROVED_LABELED, ASSET_LINK_PAUSED or ASSET_LINK_REMOVED. | [optional] |
| **approval_status** | **String** | Policy approval of the asset (&#x60;asset.policy_summary.approval_status&#x60;): APPROVED, APPROVED_LIMITED, AREA_OF_INTEREST_ONLY, DISAPPROVED or UNKNOWN. | [optional] |
| **review_status** | **String** | Policy review progress (&#x60;asset.policy_summary.review_status&#x60;): REVIEW_IN_PROGRESS, REVIEWED, UNDER_APPEAL, ELIGIBLE_MAY_SERVE or UNKNOWN. | [optional] |
| **asset_resource_name** | **String** |  | [optional] |
| **campaign_asset_resource_name** | **String** |  | [optional] |
| **text** | **String** |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ListCampaignAssets200ResponseBusinessNamesInner.new(
  primary_status: null,
  primary_status_reasons: null,
  approval_status: null,
  review_status: null,
  asset_resource_name: null,
  campaign_asset_resource_name: null,
  text: null
)
```

