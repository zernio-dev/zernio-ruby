# Zernio::AppleAdsPlatformData

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **app_id** | **String** | The App Store id of the app: the digits after &#x60;id&#x60; in its App Store URL. Required for a new campaign. | [optional] |
| **default_bid** | **Float** | The ad group&#39;s max cost per tap (CPT), in the ad account currency. |  |
| **search_match** | **Boolean** | Lets Apple match the ad group to searches from the app&#39;s metadata. Off when omitted. | [optional] |
| **devices** | **Array&lt;String&gt;** | The devices the ad group shows on. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::AppleAdsPlatformData.new(
  app_id: 6449012345,
  default_bid: 1.5,
  search_match: null,
  devices: null
)
```

