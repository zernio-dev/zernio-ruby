# Zernio::WebhookPayloadAccountAdsSyncFailedSync

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **last_successful_sync_at** | **Time** |  |  |
| **failure_count** | **Integer** | Consecutive failed sync attempts on the ad account&#39;s ads. |  |
| **error_category** | **String** | Why the ad account stopped syncing. New values may be added.  - &#x60;ad_account_not_listed&#x60;: the platform no longer returns the ad account to this connection (access removed, or a platform-side change). - &#x60;ad_account_inactive&#x60;: the platform still returns the ad account but reports it disabled, closed or restricted. Resolve it with the platform; a reconnect does not help. - &#x60;sync_error&#x60;: the platform returned an error, see &#x60;error&#x60;. - &#x60;stale&#x60;: no sync succeeded and no error was recorded.  |  |
| **error** | **String** | Human-readable detail, for display and debugging. Branch on errorCategory. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::WebhookPayloadAccountAdsSyncFailedSync.new(
  last_successful_sync_at: null,
  failure_count: null,
  error_category: null,
  error: null
)
```

