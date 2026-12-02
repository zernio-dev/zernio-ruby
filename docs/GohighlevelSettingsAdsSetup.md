# Zernio::GohighlevelSettingsAdsSetup

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **rule_takes_gohighlevel** | **Boolean** | A forwarding rule of the profile takes LeadConnector events (its sources include gohighlevel, or it has no sources filter). |  |
| **has_ad_account** | **Boolean** | The profile has an ad account that can receive conversions. Always true while ruleTakesGohighlevel is true. |  |
| **ad_accounts_to_choose** | [**Array&lt;GohighlevelSettingsAdsSetupAdAccountsToChooseInner&gt;**](GohighlevelSettingsAdsSetupAdAccountsToChooseInner.md) | The ad accounts of each platform where the profile has several and no forwarding rule yet: pick one with a forwarding rule (createForwardingRule). Empty while ruleTakesGohighlevel is true. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GohighlevelSettingsAdsSetup.new(
  rule_takes_gohighlevel: null,
  has_ad_account: null,
  ad_accounts_to_choose: null
)
```

