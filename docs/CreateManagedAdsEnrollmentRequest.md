# Zernio::CreateManagedAdsEnrollmentRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **legal_name** | **String** | The business&#39;s registered name. |  |
| **website** | **String** | The business&#39;s website (http or https). |  |
| **industry** | **String** | The business&#39;s industry. &#x60;crypto&#x60;, &#x60;gambling&#x60;, &#x60;finance&#x60;, &#x60;health&#x60;, &#x60;weight_loss&#x60;, &#x60;political&#x60;, &#x60;dating&#x60;, &#x60;adult&#x60;, &#x60;weapons&#x60; and &#x60;tobacco&#x60; are refused (400): Meta and Google restrict them. |  |
| **vat_id** | **String** | An EU VAT number (checked with VIES), or the business&#39;s tax id elsewhere. |  |
| **country** | **String** | Two-letter country code of the business. |  |
| **currency** | **String** | Only USD for now (the default). | [optional] |
| **contact_name** | **String** |  |  |
| **contact_email** | **String** | An address on the website&#39;s domain. A code to confirm it is emailed to it. |  |
| **contact_phone** | **String** |  | [optional] |
| **registered_address** | **String** | The registered address. Defaults to the workspace&#39;s billing address. | [optional] |
| **accept_fee** | **Boolean** | Must be true: accepts the Zernio fee on media spend. |  |
| **switch_billing** | **Boolean** | True to switch a per-seat workspace to usage-based billing in the same request. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CreateManagedAdsEnrollmentRequest.new(
  legal_name: null,
  website: null,
  industry: null,
  vat_id: null,
  country: null,
  currency: null,
  contact_name: null,
  contact_email: null,
  contact_phone: null,
  registered_address: null,
  accept_fee: null,
  switch_billing: null
)
```

