# Zernio::GenerateAdPreviewsRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | Zernio SocialAccount id used to resolve the Meta token. |  |
| **ad_account_id** | **String** | Platform ad account id (Meta act_&lt;n&gt;, Google customer id, LinkedIn account id, ...). |  |
| **formats** | **Array&lt;String&gt;** | Meta ad_format values, one preview per format. Defaults to [DESKTOP_FEED_STANDARD]. | [optional] |
| **existing_creative_id** | **String** | Preview an existing ad-account creative by id. Mutually exclusive with creativeSpec. | [optional] |
| **creative_spec** | **Hash&lt;String, Object&gt;** | Raw Meta creative spec forwarded to /generatepreviews. Mutually exclusive with existingCreativeId. An &#x60;object_story_spec&#x60; without &#x60;page_id&#x60; or &#x60;instagram_user_id&#x60;, and a &#x60;source_instagram_media_id&#x60; spec without &#x60;instagram_user_id&#x60;, get the connection&#39;s Facebook Page and Instagram account, as a create would. | [optional] |
| **product_item_ids** | **Array&lt;String&gt;** | Meta catalog product item ids (or &#x60;catalog_id:base64url(retailer_id)&#x60;) to render in a catalog (Advantage+ catalog) creative, forwarded as Meta&#39;s &#x60;product_item_ids&#x60;. Without it Meta picks products from the creative&#39;s product set. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GenerateAdPreviewsRequest.new(
  account_id: null,
  ad_account_id: null,
  formats: null,
  existing_creative_id: null,
  creative_spec: null,
  product_item_ids: null
)
```

