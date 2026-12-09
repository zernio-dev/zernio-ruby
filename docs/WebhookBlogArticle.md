# Zernio::WebhookBlogArticle

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The platform&#39;s article id. |  |
| **blog_id** | **String** | The blog id of &#x60;GET /v2/blogs&#x60;: &#x60;{accountId}.{platformBlogId}&#x60;. |  |
| **platform** | **String** |  |  |
| **title** | **String** |  |  |
| **handle** | **String** |  |  |
| **url** | **String** | The live address, when the platform gives one (WordPress, Wix, Webflow). |  |
| **publish_date** | **Time** | The time the article was scheduled for. |  |
| **published_at** | **Time** | When the platform published it. Null on &#x60;blog.article.failed&#x60;. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::WebhookBlogArticle.new(
  id: null,
  blog_id: null,
  platform: null,
  title: null,
  handle: null,
  url: null,
  publish_date: null,
  published_at: null
)
```

