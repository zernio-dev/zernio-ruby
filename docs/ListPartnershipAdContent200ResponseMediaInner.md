# Zernio::ListPartnershipAdContent200ResponseMediaInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  | [optional] |
| **permalink** | **String** |  | [optional] |
| **owner_id** | **String** |  | [optional] |
| **has_permission_for_partnership_ad** | **Boolean** | True when Meta reports the post as AD_READY or NEEDS_ATTENTION. | [optional] |
| **ad_eligibility** | **String** | Meta&#39;s eligibility for the post: AD_READY, NEEDS_ATTENTION, INELIGIBLE or EXCLUDED. | [optional] |
| **permission_type** | **String** | Meta&#39;s permission type for the post, passed through. | [optional] |
| **permission_status** | **String** | Meta&#39;s permission status for the post, passed through. | [optional] |
| **eligibility_errors** | **Array&lt;String&gt;** | Why Meta will not run the post, or what needs attention. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ListPartnershipAdContent200ResponseMediaInner.new(
  id: null,
  permalink: null,
  owner_id: null,
  has_permission_for_partnership_ad: null,
  ad_eligibility: null,
  permission_type: null,
  permission_status: null,
  eligibility_errors: null
)
```

