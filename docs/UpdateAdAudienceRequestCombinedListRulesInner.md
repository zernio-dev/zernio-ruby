# Zernio::UpdateAdAudienceRequestCombinedListRulesInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **operator** | **String** | any: a member of at least one list. all: a member of every list. none: a member of none of them. |  |
| **user_list_ids** | **Array&lt;String&gt;** | Google Ads user list ids. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::UpdateAdAudienceRequestCombinedListRulesInner.new(
  operator: null,
  user_list_ids: null
)
```

