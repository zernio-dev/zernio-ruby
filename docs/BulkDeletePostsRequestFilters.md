# Zernio::BulkDeletePostsRequestFilters

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **String** | A post status, such as &#x60;draft&#x60;, &#x60;scheduled&#x60; or &#x60;failed&#x60;, or a comma-separated list of them. | [optional] |
| **platform** | **String** |  | [optional] |
| **profile_id** | **String** | A profile id, or a comma-separated list of them. | [optional] |
| **created_by** | **String** | The user ID that created the posts. | [optional] |
| **date_from** | **String** | Scheduled on or after this date (&#x60;YYYY-MM-DD&#x60; or ISO 8601). | [optional] |
| **date_to** | **String** | Scheduled on or before this date (&#x60;YYYY-MM-DD&#x60; or ISO 8601). | [optional] |
| **timezone** | **String** | IANA timezone for &#x60;dateFrom&#x60; and &#x60;dateTo&#x60;. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::BulkDeletePostsRequestFilters.new(
  status: null,
  platform: null,
  profile_id: null,
  created_by: null,
  date_from: null,
  date_to: null,
  timezone: null
)
```

