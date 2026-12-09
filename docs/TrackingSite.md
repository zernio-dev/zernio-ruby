# Zernio::TrackingSite

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  | [optional] |
| **profile_id** | **String** |  | [optional] |
| **name** | **String** |  | [optional] |
| **status** | **String** | &#x60;paused&#x60; while the workspace is over its free website events for the month with no payment method: the site records nothing until one is added. | [optional] |
| **install** | [**TrackingSiteInstall**](TrackingSiteInstall.md) |  | [optional] |
| **store_orders** | **Boolean** | True when the store&#39;s orders reach Zernio from the store itself, so website purchases are forwarded but not counted twice. | [optional] |
| **site_key** | **String** | Public key that names the site in the snippet, such as &#x60;zs_...&#x60;. | [optional] |
| **domains** | **Array&lt;String&gt;** |  | [optional] |
| **custom_hostname** | [**TrackingSiteCustomHostname**](TrackingSiteCustomHostname.md) |  | [optional] |
| **proxy** | [**TrackingSiteProxy**](TrackingSiteProxy.md) |  | [optional] |
| **google_tag_ids** | **Array&lt;String&gt;** | The site&#39;s own Google tags (Tag Manager, GA4, Google Ads) its own-domain path relays to Google, so they load and measure from the site&#39;s domain. | [optional] |
| **consent_mode** | [**TrackingSiteConsentMode**](TrackingSiteConsentMode.md) |  | [optional] |
| **destinations_mode** | **String** | &#x60;auto&#x60;: the profile&#39;s ad accounts get a forwarding rule for the site&#39;s conversions when it is set up. &#x60;manual&#x60;: only the forwarding rules you create. | [optional] |
| **conversion_value** | **String** | Which amount a purchase carries as its conversion value. | [optional] |
| **custom_events** | [**Array&lt;TrackingSiteCustomEventsInner&gt;**](TrackingSiteCustomEventsInner.md) | The site&#39;s own event names, each recorded as &#x60;as&#x60; and, when &#x60;conversion&#x60; is true, stored and forwarded as a conversion. | [optional] |
| **capture_leads** | **Boolean** | A submitted form with an email or phone becomes a lead, besides its Lead conversion. | [optional] |
| **capture_widgets** | **Boolean** | The tag turns a booking or form submission in an embedded widget (Calendly, Cal.com, HubSpot, Typeform, Jotform) into a &#x60;Schedule&#x60; or &#x60;Lead&#x60;. | [optional] |
| **links_only** | **Boolean** | The site only uses Zernio tracking links and needs no tag: its install is not checked and setup reminders stop. | [optional] |
| **pixels** | [**Array&lt;TrackingSitePixel&gt;**](TrackingSitePixel.md) | The ad pixels the tag loads itself. In the EEA, UK and Switzerland none loads before the visitor accepts on the site&#39;s consent banner; elsewhere &#x60;consentMode&#x60; decides. | [optional] |
| **consent_mode_bridge** | **Boolean** | The tag writes the answer on the site&#39;s consent banner into Google Consent Mode v2: denied by default in the EEA, UK and Switzerland, then updated. On for sites created from November 2026. | [optional] |
| **checks** | [**Array&lt;TrackingSiteChecksInner&gt;**](TrackingSiteChecksInner.md) | One per setup step: &#x60;script&#x60; for the install, then one per ad account the site sends to, keyed by its platform and ids. | [optional] |
| **setup** | [**TrackingSiteSetup**](TrackingSiteSetup.md) |  | [optional] |
| **tracking_status** | **String** | Whether the site&#39;s conversions reach an ad account. The first that applies:  - &#x60;tag_not_installed&#x60;: the tag has not been seen on the site yet (its &#x60;script&#x60; check has not passed). - &#x60;ready&#x60;: the tag was seen, and a forwarding rule sends the site&#39;s website events to an ad account on its profile. - &#x60;choose_ad_account&#x60;: one ad network has several ad accounts on the profile and none is linked: choose the one that gets the conversions. - &#x60;no_ad_account_linked&#x60;: the tag was seen, but no forwarding rule sends the site&#39;s events to an ad account.  Null for a live site Zernio has not evaluated yet (every site is evaluated at least hourly). &#x60;tracking_site.status_changed&#x60; fires when it changes.  | [optional] |
| **tracking_status_detail** | **String** | &#x60;trackingStatus&#x60; in a sentence, with what to do next. | [optional] |
| **created_at** | **Time** |  | [optional] |
| **updated_at** | **Time** |  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::TrackingSite.new(
  id: null,
  profile_id: null,
  name: null,
  status: null,
  install: null,
  store_orders: null,
  site_key: null,
  domains: null,
  custom_hostname: null,
  proxy: null,
  google_tag_ids: null,
  consent_mode: null,
  destinations_mode: null,
  conversion_value: null,
  custom_events: null,
  capture_leads: null,
  capture_widgets: null,
  links_only: null,
  pixels: null,
  consent_mode_bridge: null,
  checks: null,
  setup: null,
  tracking_status: null,
  tracking_status_detail: null,
  created_at: null,
  updated_at: null
)
```

