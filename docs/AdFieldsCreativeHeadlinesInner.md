# Zernio::AdFieldsCreativeHeadlinesInner

## Class instance methods

### `openapi_one_of`

Returns the list of classes defined in oneOf.

#### Example

```ruby
require 'zernio-sdk'

Zernio::AdFieldsCreativeHeadlinesInner.openapi_one_of
# =>
# [
#   :'GoogleRsaHeadline',
#   :'String'
# ]
```

### build

Find the appropriate object from the `openapi_one_of` list and casts the data into it.

#### Example

```ruby
require 'zernio-sdk'

Zernio::AdFieldsCreativeHeadlinesInner.build(data)
# => #<GoogleRsaHeadline:0x00007fdd4aab02a0>

Zernio::AdFieldsCreativeHeadlinesInner.build(data_that_doesnt_match)
# => nil
```

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| **data** | **Mixed** | data to be matched against the list of oneOf items |

#### Return type

- `GoogleRsaHeadline`
- `String`
- `nil` (if no type matches)

