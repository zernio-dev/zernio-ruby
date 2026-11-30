# Zernio::GetInboxPostComments200ResponseCommentsInnerFrom

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  | [optional] |
| **name** | **String** |  | [optional] |
| **username** | **String** |  | [optional] |
| **picture** | **String** |  | [optional] |
| **is_owner** | **Boolean** |  | [optional] |
| **headline** | **String** | LinkedIn only: the commenter&#39;s headline. Absent when LinkedIn does not return it. | [optional] |
| **profile_url** | **String** | LinkedIn only: the commenter&#39;s public profile URL. Absent when LinkedIn does not return it. | [optional] |
| **verified_type** | **String** | X verified badge type. Only present for X comments. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetInboxPostComments200ResponseCommentsInnerFrom.new(
  id: null,
  name: null,
  username: null,
  picture: null,
  is_owner: null,
  headline: null,
  profile_url: null,
  verified_type: null
)
```

