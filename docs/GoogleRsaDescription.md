# Zernio::GoogleRsaDescription

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **text** | **String** | 90 characters at most as Google counts them: a {KeyWord:default}, {LOCATION(City):default} or {CUSTOMIZER.name:default} tag counts its default text, an {&#x3D;IF(...,text):default} function its longer branch, and a {COUNTDOWN(...)} 8 characters. |  |
| **pinned_field** | **String** | Optional fixed description position. Omit to leave the asset unpinned. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GoogleRsaDescription.new(
  text: null,
  pinned_field: null
)
```

