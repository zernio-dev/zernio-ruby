# Zernio::UpdateTrackingSiteRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  | [optional] |
| **pixels** | [**Array&lt;TrackingSitePixel&gt;**](TrackingSitePixel.md) | The ad pixels the tag loads once consent allows, up to 20, one Microsoft UET tag at most. &#x60;null&#x60; or &#x60;[]&#x60; removes them. | [optional] |
| **consent_mode_bridge** | **Boolean** | Write the site&#39;s consent banner into Google Consent Mode v2: a denied default in the EEA, UK and Switzerland where the page sets none, then each update. | [optional] |
| **domains** | **Array&lt;String&gt;** | Hosts allowed to send events, such as &#x60;brand.com&#x60;. Events from any other origin are dropped. | [optional] |
| **consent_mode** | [**TrackingSiteConsentMode**](TrackingSiteConsentMode.md) |  | [optional] |
| **destinations_mode** | **String** | &#x60;auto&#x60;: the profile&#39;s ad accounts get a forwarding rule for the site&#39;s conversions when it is set up. &#x60;manual&#x60;: only the forwarding rules you create. | [optional] |
| **conversion_value** | **String** | Which amount a purchase carries as its conversion value. | [optional] |
| **custom_events** | [**Array&lt;UpdateTrackingSiteRequestCustomEventsInner&gt;**](UpdateTrackingSiteRequestCustomEventsInner.md) | Up to 50, names unique ignoring case. &#x60;null&#x60; or &#x60;[]&#x60; removes them. | [optional] |
| **capture_leads** | **Boolean** | Turn a submitted form with an email or phone into a lead, besides its Lead conversion. | [optional] |
| **capture_widgets** | **Boolean** | Turn a booking or form submission in an embedded widget (Calendly, Cal.com, HubSpot, Typeform, Jotform) into a &#x60;Schedule&#x60; or &#x60;Lead&#x60;. | [optional] |
| **links_only** | **Boolean** | The site only uses Zernio tracking links and needs no tag: stops the install check and setup reminders. &#x60;false&#x60; waits for the tag again. | [optional] |
| **custom_hostname** | **String** | A subdomain of one of the site&#39;s domains, never the domain itself. &#x60;null&#x60; removes it. | [optional] |
| **proxy_path** | **String** | The path your server forwards to the collector, such as &#x60;/zt&#x60;. &#x60;null&#x60; removes it. | [optional] |
| **google_tag_ids** | **Array&lt;String&gt;** | Google tag ids such as &#x60;GTM-XXXXXXX&#x60;, &#x60;G-XXXXXXXXXX&#x60; or &#x60;AW-XXXXXXXXXX&#x60;, up to 10. &#x60;null&#x60; or &#x60;[]&#x60; removes them. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::UpdateTrackingSiteRequest.new(
  name: null,
  pixels: null,
  consent_mode_bridge: null,
  domains: null,
  consent_mode: null,
  destinations_mode: null,
  conversion_value: null,
  custom_events: null,
  capture_leads: null,
  capture_widgets: null,
  links_only: null,
  custom_hostname: null,
  proxy_path: null,
  google_tag_ids: null
)
```

