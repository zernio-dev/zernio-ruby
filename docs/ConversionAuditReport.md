# Zernio::ConversionAuditReport

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **url** | **String** | The normalized URL that was scanned. |  |
| **domain** | **String** | The scanned host without &#x60;www.&#x60;. |  |
| **score** | **Float** | Conversion tracking score, 0-100. Higher means a more complete setup and less signal at risk. |  |
| **grade** | **String** | Letter grade for the score. |  |
| **score_range** | [**ConversionAuditReportScoreRange**](ConversionAuditReportScoreRange.md) |  | [optional] |
| **estimated_signal_loss_pct** | **Float** | Share of the conversions across every network that fires which is at risk if the networks without a verified server path run browser-only, 0-100. A verified network counts as 0. Consent checks and tags that never fire are not counted here; &#x60;gradeReason&#x60; says how they affect the grade. |  |
| **grade_reason** | **String** | One plain line tying the grade to &#x60;estimatedSignalLossPct&#x60;: whether the grade comes mostly from the conversions at risk or from what that share leaves out (consent, tags not firing, matching), named. Absent when the score lost no points. | [optional] |
| **platforms** | [**Array&lt;ConversionAuditReportPlatformsInner&gt;**](ConversionAuditReportPlatformsInner.md) | One finding per ad platform the scan looked for. |  |
| **browser_only** | **Boolean** | True when every active platform is tracked browser-only. |  |
| **consent_manager** | **String** | Consent manager found on the page, or null. |  |
| **active_platform_count** | **Integer** | How many ad platforms the scan found any tracking for. |  |
| **visibility** | **String** | &#x60;full&#x60; &#x3D; pixels were visible, &#x60;limited&#x60; &#x3D; tags load dynamically so not all are visible, &#x60;none&#x60; &#x3D; nothing found. |  |
| **scanner_blocked** | **Boolean** | Always &#x60;true&#x60; when present: set when the site served our page fetch a bot wall and showed no pixel. The report is a partial, source-only read, so &#x60;score&#x60; and &#x60;grade&#x60; are placeholders, not a verdict, and &#x60;networks&#x60; is empty. | [optional] |
| **site_signals** | **Array&lt;String&gt;** | Site tech recognized (Shopify, WooCommerce, ...). |  |
| **scan_mode** | **String** | &#x60;rendered&#x60; when a headless browser ran the page and its requests were checked, &#x60;static&#x60; for the page source only. | [optional] |
| **limitations** | **Array&lt;String&gt;** | What this scan could not see. | [optional] |
| **checks** | [**Array&lt;ConversionAuditReportChecksInner&gt;**](ConversionAuditReportChecksInner.md) | The scored checks behind &#x60;score&#x60;. | [optional] |
| **server_side** | [**ConversionAuditReportServerSide**](ConversionAuditReportServerSide.md) |  | [optional] |
| **consent** | [**ConversionAuditReportConsent**](ConversionAuditReportConsent.md) |  | [optional] |
| **consent_scan** | [**ConversionAuditReportConsentScan**](ConversionAuditReportConsentScan.md) |  | [optional] |
| **tag_managers** | **Array&lt;String&gt;** |  | [optional] |
| **other_networks** | [**Array&lt;ConversionAuditReportOtherNetworksInner&gt;**](ConversionAuditReportOtherNetworksInner.md) | Ad networks found that the score does not cover. &#x60;relaySupported&#x60; is true when Zernio can send them conversions. | [optional] |
| **other_networks_configured** | [**Array&lt;ConversionAuditReportOtherNetworksInner&gt;**](ConversionAuditReportOtherNetworksInner.md) | Rendered scans: unscored ad networks found only in a Google Tag Manager container that the visit never saw load or send. Not counted in &#x60;otherNetworks&#x60;. | [optional] |
| **favicon_url** | **String** | The site&#39;s icon. Absent when the site was unreachable. | [optional] |
| **favicon_data** | **String** | The site&#39;s icon as a small &#x60;data:&#x60; URI (a 64 px PNG or a small SVG), to show it without another request. Absent when no icon was found during the scan. | [optional] |
| **summary** | **String** | One-paragraph summary of the audit. |  |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::ConversionAuditReport.new(
  url: null,
  domain: null,
  score: null,
  grade: null,
  score_range: null,
  estimated_signal_loss_pct: null,
  grade_reason: null,
  platforms: null,
  browser_only: null,
  consent_manager: null,
  active_platform_count: null,
  visibility: null,
  scanner_blocked: null,
  site_signals: null,
  scan_mode: null,
  limitations: null,
  checks: null,
  server_side: null,
  consent: null,
  consent_scan: null,
  tag_managers: null,
  other_networks: null,
  other_networks_configured: null,
  favicon_url: null,
  favicon_data: null,
  summary: null
)
```

