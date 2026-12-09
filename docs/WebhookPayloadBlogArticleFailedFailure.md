# Zernio::WebhookPayloadBlogArticleFailedFailure

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **reason** | **String** | - &#x60;not_published&#x60;: an hour after its publish time the platform still had it scheduled (a WordPress site whose WP-Cron did not run, for example). - &#x60;not_found&#x60;: the platform no longer has the article (deleted on the platform). - &#x60;platform_error&#x60;: for an hour after its publish time the platform answered errors when Zernio read the article. - &#x60;account_unavailable&#x60;: the account was disconnected, so Zernio could not read the article for an hour after its publish time.  |  |
| **message** | **String** | What happened, in a sentence. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::WebhookPayloadBlogArticleFailedFailure.new(
  reason: null,
  message: null
)
```

