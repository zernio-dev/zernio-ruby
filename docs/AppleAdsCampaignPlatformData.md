# Zernio::AppleAdsCampaignPlatformData

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **app_id** | **String** | The App Store id of the app: the digits after &#x60;id&#x60; in its App Store URL. |  |
| **french_business** | **Boolean** | The new campaign&#39;s Sapin Law answer: &#x60;true&#x60; when the advertiser is a French business, &#x60;false&#x60; when not, unanswered when omitted. Apple may limit or pause delivery in France while it is unanswered, and takes it only at creation (change it later in Apple Ads). | [optional] |
| **invoice_detail** | [**AppleAdsInvoiceDetail**](AppleAdsInvoiceDetail.md) |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::AppleAdsCampaignPlatformData.new(
  app_id: 6449012345,
  french_business: null,
  invoice_detail: null
)
```

