# Zernio::GetManagedAdsEnrollment200ResponseGoogleVerificationsInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **managed_ad_account_id** | **String** |  |  |
| **enrollment_id** | **String** | The business the account was opened for: Google verifies that business. | [optional] |
| **name** | **String** |  |  |
| **platform_ad_account_id** | **String** | The Google Ads customer id. |  |
| **display** | **String** | &#x60;handled&#x60;: Zernio completes the verification, nothing for you to do unless &#x60;missingDetails&#x60; lists something. &#x60;documents_needed&#x60;: upload what &#x60;needs&#x60; lists. &#x60;verify_with_google&#x60;: verify at Google, at &#x60;link&#x60;, which Zernio shared (usually for an individual applicant). |  |
| **verified** | **Boolean** | With &#x60;handled&#x60;: whether Google verified the advertiser. | [optional] |
| **stage** | **String** | With &#x60;handled&#x60;: &#x60;not_asked&#x60; while Google has not asked for verification, &#x60;in_progress&#x60; once it has, &#x60;verified&#x60; once Google confirmed the advertiser. | [optional] |
| **missing_details** | **Array&lt;String&gt;** | With &#x60;handled&#x60;: what the application still lacks for Google to verify the business. Send it with &#x60;PATCH /v1/ads/managed/enrollment&#x60;, as &#x60;registeredAddress&#x60; and &#x60;registrationDocumentKey&#x60;. Absent when nothing is missing. | [optional] |
| **link** | **String** | With &#x60;verify_with_google&#x60;: Google&#39;s verification page. | [optional] |
| **needs** | **Array&lt;String&gt;** | With &#x60;documents_needed&#x60;: the documents still missing. | [optional] |
| **deadline** | **Time** | With &#x60;documents_needed&#x60; or &#x60;verify_with_google&#x60;: Google&#39;s deadline. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetManagedAdsEnrollment200ResponseGoogleVerificationsInner.new(
  managed_ad_account_id: null,
  enrollment_id: null,
  name: null,
  platform_ad_account_id: null,
  display: null,
  verified: null,
  stage: null,
  missing_details: null,
  link: null,
  needs: null,
  deadline: null
)
```

