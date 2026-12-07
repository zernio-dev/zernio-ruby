# Zernio::ListTrackingSiteRecentHits200ResponseHitsInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The hit&#39;s event id. |  |
| **received_at** | **Time** |  |  |
| **event_name** | **String** | Such as &#x60;PageView&#x60;, &#x60;Purchase&#x60;, or a name the site pushed. |  |
| **page_path** | **String** | The page&#39;s path, without its query. |  |
| **pixels** | **Array&lt;String&gt;** | The ad pixels that fired for this hit. |  |
| **ad_storage** | **Boolean** | Whether the visitor allowed ad storage. |  |
| **bot** | **Boolean** | Whether the hit came from a bot. |  |
| **unmapped** | **Boolean** | An event name the site sent that neither its &#x60;customEvents&#x60; nor the standard names match. It is recorded but not stored as a conversion or forwarded. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ListTrackingSiteRecentHits200ResponseHitsInner.new(
  id: null,
  received_at: null,
  event_name: null,
  page_path: null,
  pixels: null,
  ad_storage: null,
  bot: null,
  unmapped: null
)
```

