# Zernio::GetManagedAdsEnrollment200ResponseGoogleVerificationsInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **managed_ad_account_id** | **String** |  |  |
| **name** | **String** |  |  |
| **platform_ad_account_id** | **String** | The Google Ads customer id. |  |
| **display** | **String** | &#x60;handled&#x60;: Zernio completes the verification, nothing for you to do. &#x60;documents_needed&#x60;: upload what &#x60;needs&#x60; lists. |  |
| **verified** | **Boolean** | With &#x60;handled&#x60;: whether Google verified the advertiser. | [optional] |
| **needs** | **Array&lt;String&gt;** | With &#x60;documents_needed&#x60;: the documents still missing. | [optional] |
| **deadline** | **Time** | With &#x60;documents_needed&#x60;: Google&#39;s deadline. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetManagedAdsEnrollment200ResponseGoogleVerificationsInner.new(
  managed_ad_account_id: null,
  name: null,
  platform_ad_account_id: null,
  display: null,
  verified: null,
  needs: null,
  deadline: null
)
```

