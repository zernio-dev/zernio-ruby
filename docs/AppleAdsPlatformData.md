# Zernio::AppleAdsPlatformData

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **app_id** | **String** | The App Store id of the app: the digits after &#x60;id&#x60; in its App Store URL. Required for a new campaign. | [optional] |
| **default_bid** | **Float** | The ad group&#39;s max cost per tap (CPT), in the ad account currency. Required, except in a campaign that bids automatically, which refuses it. | [optional] |
| **target_cost_per_install** | **Float** | Makes a new campaign bid automatically (Apple&#39;s Maximize Conversions): the average cost per install Apple aims for, in the ad account currency. A goal, not a cap.  The campaign starts with one ad group whose searches Apple picks, so &#x60;defaultBid&#x60;, &#x60;searchMatch&#x60;, &#x60;devices&#x60;, &#x60;customerType&#x60;, &#x60;keywords&#x60; and targeting are refused with it; add your own keywords in another ad group with &#x60;existingCampaignId&#x60;. | [optional] |
| **search_match** | **Boolean** | Lets Apple match the ad group to searches from the app&#39;s metadata. Off when omitted. | [optional] |
| **devices** | **Array&lt;String&gt;** | The devices the ad group shows on. | [optional] |
| **customer_type** | **String** | Who the new ad group reaches: &#x60;all&#x60; (the default), &#x60;new&#x60; (people who never downloaded the campaign&#39;s app) or &#x60;returning&#x60; (people who already did). | [optional] |
| **product_page_id** | **String** | A custom product page of the campaign&#39;s app, by its App Store Connect id: the ad opens it instead of the default App Store page. The page must be visible. Refused in a new campaign with &#x60;targetCostPerInstall&#x60;. Required with &#x60;adSetId&#x60;, which adds this ad to an existing ad group. | [optional] |
| **french_business** | **Boolean** | The new campaign&#39;s Sapin Law answer: &#x60;true&#x60; when the advertiser is a French business, &#x60;false&#x60; when not, unanswered when omitted. Apple may limit or pause delivery in France while it is unanswered, and takes it only at creation (change it later in Apple Ads). | [optional] |
| **invoice_detail** | [**AppleAdsInvoiceDetail**](AppleAdsInvoiceDetail.md) |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::AppleAdsPlatformData.new(
  app_id: 6449012345,
  default_bid: 1.5,
  target_cost_per_install: 3,
  search_match: null,
  devices: null,
  customer_type: null,
  product_page_id: 133fc807-d4d5-4c77-92ae-1d6ffdf0c7dc,
  french_business: null,
  invoice_detail: null
)
```

