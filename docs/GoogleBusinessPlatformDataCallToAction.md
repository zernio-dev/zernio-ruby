# Zernio::GoogleBusinessPlatformDataCallToAction

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** | Button action type: LEARN_MORE, BOOK, ORDER, SHOP, SIGN_UP, CALL. CALL dials the phone number of the listing and ignores url. |  |
| **url** | **String** | Destination URL for the CTA button. Ignored for CALL, which dials the phone number of the listing. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GoogleBusinessPlatformDataCallToAction.new(
  type: null,
  url: null
)
```

