# Zernio::BulkDeletePosts400Response

## Class instance methods

### `openapi_one_of`

Returns the list of classes defined in oneOf.

#### Example

```ruby
require 'zernio-sdk'

Zernio::BulkDeletePosts400Response.openapi_one_of
# =>
# [
#   :'BulkDeletePosts400ResponseOneOf',
#   :'ErrorResponse'
# ]
```

### build

Find the appropriate object from the `openapi_one_of` list and casts the data into it.

#### Example

```ruby
require 'zernio-sdk'

Zernio::BulkDeletePosts400Response.build(data)
# => #<BulkDeletePosts400ResponseOneOf:0x00007fdd4aab02a0>

Zernio::BulkDeletePosts400Response.build(data_that_doesnt_match)
# => nil
```

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| **data** | **Mixed** | data to be matched against the list of oneOf items |

#### Return type

- `BulkDeletePosts400ResponseOneOf`
- `ErrorResponse`
- `nil` (if no type matches)

