# Zernio::CreateManagedAdAccountPagePortfolioRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **consent** | **Boolean** | Must be true: the person agreed that Meta keeps the portfolio permanently. |  |
| **name** | **String** | The portfolio&#39;s name. Defaults to the Page&#39;s name. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CreateManagedAdAccountPagePortfolioRequest.new(
  consent: null,
  name: null
)
```

