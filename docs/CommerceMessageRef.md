# Zernio::CommerceMessageRef

## Class instance methods

### `openapi_one_of`

Returns the list of classes defined in oneOf.

#### Example

```ruby
require 'zernio-sdk'

Zernio::CommerceMessageRef.openapi_one_of
# =>
# [
#   :'CommerceMessageRefOneOf',
#   :'CommerceMessageRefOneOf1',
#   :'CommerceMessageRefOneOf2'
# ]
```

### build

Find the appropriate object from the `openapi_one_of` list and casts the data into it.

#### Example

```ruby
require 'zernio-sdk'

Zernio::CommerceMessageRef.build(data)
# => #<CommerceMessageRefOneOf:0x00007fdd4aab02a0>

Zernio::CommerceMessageRef.build(data_that_doesnt_match)
# => nil
```

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| **data** | **Mixed** | data to be matched against the list of oneOf items |

#### Return type

- `CommerceMessageRefOneOf`
- `CommerceMessageRefOneOf1`
- `CommerceMessageRefOneOf2`
- `nil` (if no type matches)

