# Zernio::GetManagedAdsEnrollment200ResponsePagination

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **next_cursor** | **String** | Opaque cursor to pass as &#x60;cursor&#x60; for the next page, or null when no more records remain. |  |
| **has_more** | **Boolean** | True when more records follow this page. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetManagedAdsEnrollment200ResponsePagination.new(
  next_cursor: null,
  has_more: null
)
```

