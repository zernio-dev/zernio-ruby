# Zernio::GetManagedAdsCapabilities200ResponseCapabilities

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **unavailable_special_ad_categories** | **Array&lt;String&gt;** | Meta special ad categories refused (400) on an ad account by Zernio. | [optional] |
| **unavailable_special_ad_categories_message** | **String** |  | [optional] |
| **unavailable_countries** | [**Array&lt;GetManagedAdsCapabilities200ResponseCapabilitiesUnavailableCountriesInner&gt;**](GetManagedAdsCapabilities200ResponseCapabilitiesUnavailableCountriesInner.md) |  | [optional] |
| **unavailable_country_groups** | **Array&lt;String&gt;** | Meta country groups that take in an unavailable country. | [optional] |
| **unavailable_countries_message** | **String** |  | [optional] |
| **unavailable_campaign_types** | **Array&lt;String&gt;** |  | [optional] |
| **unavailable_campaign_types_message** | **String** |  | [optional] |
| **unavailable_merchant_center** | **Boolean** | True: use the Merchant Center Zernio sets up (&#x60;POST /v1/connect/googleads/zernio-managed/{managedAdAccountId}/merchant-center&#x60;), not your own. | [optional] |
| **reserved_buying** | [**GetManagedAdsCapabilities200ResponseCapabilitiesReservedBuying**](GetManagedAdsCapabilities200ResponseCapabilitiesReservedBuying.md) |  | [optional] |
| **checked_changes** | **Array&lt;String&gt;** | The kinds of ad changes the Zernio check reviews before they go live. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GetManagedAdsCapabilities200ResponseCapabilities.new(
  unavailable_special_ad_categories: null,
  unavailable_special_ad_categories_message: null,
  unavailable_countries: null,
  unavailable_country_groups: null,
  unavailable_countries_message: null,
  unavailable_campaign_types: null,
  unavailable_campaign_types_message: null,
  unavailable_merchant_center: null,
  reserved_buying: null,
  checked_changes: null
)
```

