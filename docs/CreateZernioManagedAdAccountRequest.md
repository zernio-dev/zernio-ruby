# Zernio::CreateZernioManagedAdAccountRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_id** | **String** | Optional: the profile to open the account in. Defaults to the business&#39;s linked profile, or creates one for the enrollment when missing. | [optional] |
| **time_zone** | **String** | Optional: IANA time zone of the account, for example &#x60;Europe/Madrid&#x60;. Derived from the business&#39;s country and registered address when omitted. | [optional] |
| **currency** | **String** | ISO 4217 account currency (&#x60;USD&#x60;, &#x60;EUR&#x60;, or &#x60;GBP&#x60;). Immutable after creation. &#x60;EUR&#x60; and &#x60;GBP&#x60; require multi-currency enablement on the workspace and settle against your USD balance at 0% pass-through daily ECB reference rates. | [optional][default to &#39;USD&#39;] |
| **enrollment_id** | **String** | The business the account is for: the &#x60;id&#x60; of one of the workspace&#39;s applications (&#x60;GET /v1/ads/managed/enrollment&#x60;, &#x60;enrollments&#x60;). Optional when it can be resolved from the workspace, &#x60;profileId&#x60;, &#x60;website&#x60; or &#x60;customerLegalName&#x60;. | [optional] |
| **website** | **String** | Optional: resolves the business by website domain when &#x60;enrollmentId&#x60; is omitted. | [optional] |
| **customer_legal_name** | **String** | The legal name of the business the ads are for. Without &#x60;enrollmentId&#x60;, it picks the business whose legal name matches exactly (case, punctuation and legal suffix aside). Required before the workspace has applied. | [optional] |
| **name** | **String** | The account&#39;s name. | [optional] |
| **end_advertiser_id** | **String** | Meta: the numeric id of your Facebook Page the ads are for. | [optional] |
| **dsa_payor** | **String** | Meta: who pays for the ads, as the EU Digital Services Act asks. | [optional] |
| **alert_email** | **String** | Where account alerts are emailed. Defaults to the workspace billing email when omitted. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CreateZernioManagedAdAccountRequest.new(
  profile_id: null,
  time_zone: null,
  currency: null,
  enrollment_id: null,
  website: null,
  customer_legal_name: null,
  name: null,
  end_advertiser_id: null,
  dsa_payor: null,
  alert_email: null
)
```

