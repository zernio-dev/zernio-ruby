# Zernio::ListWhatsAppNumberCountries200ResponseCountriesInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **code** | **String** | ISO 3166-1 alpha-2 | [optional] |
| **tier** | **Integer** |  | [optional] |
| **monthly_cents** | **Integer** | Monthly price in cents for a new number of the default (first) type. See types for each option. Prices range from $3 to $30 per month. | [optional] |
| **needs_kyc** | **Boolean** |  | [optional] |
| **outbound_calling_available** | **Boolean** |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ListWhatsAppNumberCountries200ResponseCountriesInner.new(
  code: null,
  tier: null,
  monthly_cents: null,
  needs_kyc: null,
  outbound_calling_available: null
)
```

