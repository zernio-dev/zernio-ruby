# Zernio::CreateInboxConversation429Response

## Class instance methods

### `openapi_one_of`

Returns the list of classes defined in oneOf.

#### Example

```ruby
require 'zernio-sdk'

Zernio::CreateInboxConversation429Response.openapi_one_of
# =>
# [
#   :'ApiKeyRateLimitError',
#   :'CreateInboxConversation429ResponseOneOf'
# ]
```

### build

Find the appropriate object from the `openapi_one_of` list and casts the data into it.

#### Example

```ruby
require 'zernio-sdk'

Zernio::CreateInboxConversation429Response.build(data)
# => #<ApiKeyRateLimitError:0x00007fdd4aab02a0>

Zernio::CreateInboxConversation429Response.build(data_that_doesnt_match)
# => nil
```

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| **data** | **Mixed** | data to be matched against the list of oneOf items |

#### Return type

- `ApiKeyRateLimitError`
- `CreateInboxConversation429ResponseOneOf`
- `nil` (if no type matches)

