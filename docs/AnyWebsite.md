# Zernio::AnyWebsite

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_id** | **String** |  |  |
| **url** | **String** | The website, such as &#x60;https://brand.com&#x60;. A bare domain also allows its &#x60;www.&#x60; host. |  |
| **ad_accounts** | [**Array&lt;TrackingSiteAdAccountsInner&gt;**](TrackingSiteAdAccountsInner.md) | The ad accounts the new site sends its conversions to, named as &#x60;POST /v1/tracking-sites/ad-accounts/link&#x60; names them (from the ad accounts list). Each one is linked to this site only; each ad account and destination may appear once. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::AnyWebsite.new(
  profile_id: null,
  url: null,
  ad_accounts: null
)
```

