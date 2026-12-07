# Zernio::CreatorCampaignPayTerms

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **state** | **String** | &#x60;open&#x60;: any change. &#x60;increase_only&#x60;: a creator joined, so only changes that pay creators more. &#x60;locked&#x60;: none. |  |
| **reason** | **String** | &#x60;joined&#x60; with &#x60;increase_only&#x60;. &#x60;started&#x60;, &#x60;earned&#x60; or &#x60;closed&#x60; with &#x60;locked&#x60;. Null while &#x60;open&#x60;. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CreatorCampaignPayTerms.new(
  state: null,
  reason: null
)
```

