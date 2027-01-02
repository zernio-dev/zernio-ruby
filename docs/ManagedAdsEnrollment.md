# Zernio::ManagedAdsEnrollment

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **status** | **String** | &#x60;approved&#x60; when the checks passed, &#x60;pending&#x60; while Zernio reviews it, or &#x60;rejected&#x60; with &#x60;decisionReason&#x60;. &#x60;awaiting_email_verification&#x60; is a legacy status only. |  |
| **review** | **String** | While pending: &#x60;automatic&#x60; (the automatic check, usually a few minutes) or &#x60;person&#x60; (a person at Zernio, usually within a business day: for example a contact email at a public provider). Null once decided. | [optional] |
| **entity_type** | **String** | Who applied: a business, or a person (a sole trader, for example). |  |
| **verifies_with_google** | **Boolean** | True when the applicant verifies their own identity at Google through a client link Zernio shares: an individual, or a sole trader who applied as a business. False otherwise: Zernio sets up the payments profile. | [optional] |
| **legal_name** | **String** |  |  |
| **website** | **String** |  |  |
| **industry** | **String** | One of the industry ids &#x60;POST /v1/ads/managed/enrollment&#x60; accepts. |  |
| **vat_id** | **String** | The tax id applied with: an EU VAT number, or the business&#39;s tax id elsewhere. An empty string when an individual applied without one. |  |
| **country** | **String** | Two-letter country code. |  |
| **currency** | **String** | Always &#x60;USD&#x60; for now. |  |
| **contact_name** | **String** |  |  |
| **contact_email** | **String** | Contact email for the application, defaulting to the workspace email when omitted; null when neither is available. |  |
| **contact_email_verified** | **Boolean** |  |  |
| **contact_email_verification_sent_at** | **String** | Legacy field; always null for new enrollments (no email verification code is sent). |  |
| **contact_email_verification_expires_at** | **String** | Legacy field; always null for new enrollments (no email verification code is sent). |  |
| **contact_phone** | **String** |  |  |
| **registered_address** | **String** | The registered address. Null when none was sent; the workspace&#39;s billing address stands in. |  |
| **registration_document_uploaded** | **Boolean** | Whether the company registration document is on file. |  |
| **representative_id_uploaded** | **Boolean** | Whether the photo ID of the business&#39;s authorized representative is on file. |  |
| **brand_name** | **String** | The brand or trading name the ads show, when it differs from the legal name. Null when not given. | [optional] |
| **applying_for** | **String** | &#x60;own&#x60;: the applicant&#39;s own business; &#x60;client&#x60;: an agency or freelancer applying for a client&#39;s business. Null on applications made before it was asked. | [optional] |
| **replace_on_suspension** | **Boolean** | Whether a Google account closed for inactivity should be replaced automatically. Meta is not available yet. |  |
| **client_note** | **String** | With &#x60;applyingFor: client&#x60;: how the applicant works with that client. | [optional] |
| **info_request** | [**ManagedAdsEnrollmentInfoRequest**](ManagedAdsEnrollmentInfoRequest.md) |  | [optional] |
| **dns_proof** | [**ManagedAdsEnrollmentDnsProof**](ManagedAdsEnrollmentDnsProof.md) |  | [optional] |
| **fee_bps** | **Integer** | The Zernio fee on media spend the applicant accepted, in basis points. Current managed ad spend has no platform fee. |  |
| **fee_accepted_at** | **Time** |  |  |
| **decision_reason** | **String** | Why the application was rejected. Null otherwise. |  |
| **decided_at** | **Time** |  |  |
| **created_at** | **Time** |  |  |
| **profile_id** | **String** | The profile the business is linked to, if any. Set when the business applies (&#x60;profileId&#x60;). | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ManagedAdsEnrollment.new(
  id: null,
  status: null,
  review: null,
  entity_type: null,
  verifies_with_google: null,
  legal_name: null,
  website: null,
  industry: null,
  vat_id: null,
  country: null,
  currency: null,
  contact_name: null,
  contact_email: null,
  contact_email_verified: null,
  contact_email_verification_sent_at: null,
  contact_email_verification_expires_at: null,
  contact_phone: null,
  registered_address: null,
  registration_document_uploaded: null,
  representative_id_uploaded: null,
  brand_name: null,
  applying_for: null,
  replace_on_suspension: null,
  client_note: null,
  info_request: null,
  dns_proof: null,
  fee_bps: null,
  fee_accepted_at: null,
  decision_reason: null,
  decided_at: null,
  created_at: null,
  profile_id: null
)
```

