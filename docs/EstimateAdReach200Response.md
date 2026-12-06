# Zernio::EstimateAdReach200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **available** | **Boolean** | Whether a pre-flight estimate is available on this platform. False for Google and TikTok. |  |
| **lower** | **Integer** | Lower bound of the estimated reachable audience. Present only when available. | [optional] |
| **upper** | **Integer** | Upper bound of the estimated reachable audience. Present only when available. | [optional] |
| **daily** | **Integer** | Optional estimated daily reach/results at the given budget, when the platform returns it. | [optional] |
| **active** | **Integer** | LinkedIn only. LinkedIn&#39;s &#x60;audienceCounts.active&#x60;, verbatim: the active subset of the same audience &#x60;lower&#x60;/&#x60;upper&#x60; carry as its &#x60;total&#x60;. Absent when LinkedIn does not report it; &#x60;0&#x60; is a real answer, not a missing one. | [optional] |
| **currency** | **String** | Currency of any monetary fields in the estimate, when applicable. | [optional] |
| **estimate_ready** | **Boolean** | Meta only. False when Meta is still computing the estimate (the audience is too new); retry shortly. | [optional] |
| **estimable** | **Boolean** | Meta only. False when Meta returned a row but will never estimate this targeting, for example a geo_locations that lists a country together with a city or region inside it: stop polling and fix the targeting. Absent or true when the targeting can be estimated. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::EstimateAdReach200Response.new(
  available: null,
  lower: null,
  upper: null,
  daily: null,
  active: null,
  currency: null,
  estimate_ready: null,
  estimable: null
)
```

