# Zernio::DeleteLead200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **String** |  |  |
| **deleted** | [**DeleteLead200ResponseDeleted**](DeleteLead200ResponseDeleted.md) |  |  |
| **meta_deletion** | **String** |  |  |
| **meta_error** | **String** | Why Meta could not be reached. Only when metaDeletion is failed. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::DeleteLead200Response.new(
  status: success,
  deleted: null,
  meta_deletion: null,
  meta_error: null
)
```

