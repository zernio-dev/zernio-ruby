# Zernio::AdInsightsApi

All URIs are relative to *https://zernio.com/api*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**create_ad_insights_report**](AdInsightsApi.md#create_ad_insights_report) | **POST** /v1/ads/insights/reports | Submit async insights report |
| [**generate_keyword_historical_metrics**](AdInsightsApi.md#generate_keyword_historical_metrics) | **POST** /v1/ads/keywords/historical-metrics | Get historical keyword metrics |
| [**generate_keyword_ideas**](AdInsightsApi.md#generate_keyword_ideas) | **POST** /v1/ads/keywords/ideas | Generate keyword ideas |
| [**get_ad_analytics**](AdInsightsApi.md#get_ad_analytics) | **GET** /v1/ads/{adId}/analytics | Get ad analytics |
| [**get_ad_insights_report**](AdInsightsApi.md#get_ad_insights_report) | **GET** /v1/ads/insights/reports/{reportRunId} | Poll an async insights report run |
| [**get_ads_search_terms**](AdInsightsApi.md#get_ads_search_terms) | **GET** /v1/ads/search-terms | Search terms report |
| [**get_campaign_analytics**](AdInsightsApi.md#get_campaign_analytics) | **GET** /v1/ads/campaigns/{campaignId}/analytics | Get campaign analytics |
| [**get_tik_tok_smart_plus_material_report**](AdInsightsApi.md#get_tik_tok_smart_plus_material_report) | **GET** /v1/ads/tiktok-smart-plus-materials | Per-creative performance inside TikTok Smart+ ads |
| [**list_local_services_lead_conversations**](AdInsightsApi.md#list_local_services_lead_conversations) | **GET** /v1/ads/local-services/leads/{leadId}/conversations | List lead conversations |
| [**list_local_services_leads**](AdInsightsApi.md#list_local_services_leads) | **GET** /v1/ads/local-services/leads | Google Local Services Ads leads |
| [**query_ad_insights**](AdInsightsApi.md#query_ad_insights) | **GET** /v1/ads/insights | Flexible live insights query |


## create_ad_insights_report

> <CreateAdInsightsReport202Response> create_ad_insights_report(create_ad_insights_report_request)

Submit async insights report

Starts a background Meta insights report for long date ranges or large accounts where a live query would be too slow.  Same query surface as GET /v1/ads/insights, but in the JSON body; Meta processes the report server-side, which is the right choice for long ranges or large accounts where the sync query is slow or rate-limited. Returns a `reportRunId` to poll via GET /v1/ads/insights/reports/{reportRunId}. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdInsightsApi.new
create_ad_insights_report_request = Zernio::CreateAdInsightsReportRequest.new({account_id: 'account_id_example', object_id: 'object_id_example'}) # CreateAdInsightsReportRequest | 

begin
  # Submit async insights report
  result = api_instance.create_ad_insights_report(create_ad_insights_report_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdInsightsApi->create_ad_insights_report: #{e}"
end
```

#### Using the create_ad_insights_report_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateAdInsightsReport202Response>, Integer, Hash)> create_ad_insights_report_with_http_info(create_ad_insights_report_request)

```ruby
begin
  # Submit async insights report
  data, status_code, headers = api_instance.create_ad_insights_report_with_http_info(create_ad_insights_report_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateAdInsightsReport202Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdInsightsApi->create_ad_insights_report_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_ad_insights_report_request** | [**CreateAdInsightsReportRequest**](CreateAdInsightsReportRequest.md) |  |  |

### Return type

[**CreateAdInsightsReport202Response**](CreateAdInsightsReport202Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## generate_keyword_historical_metrics

> <GenerateKeywordHistoricalMetrics200Response> generate_keyword_historical_metrics(generate_keyword_historical_metrics_request)

Get historical keyword metrics

Gets historical search volume, competition and bid ranges for up to 1,000 keywords from Google Keyword Planner.  Google Ads only. Runs Keyword Planner's generateKeywordHistoricalMetrics for up to 1,000 exact keywords: historical search volume, competition and top-of-page bid ranges, plus averageCpcMicros when includeAverageCpc is set. Rows come back verbatim; counters are int64s encoded as strings, bid/CPC values are micros of the account currency. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdInsightsApi.new
generate_keyword_historical_metrics_request = Zernio::GenerateKeywordHistoricalMetricsRequest.new({account_id: 'account_id_example', keywords: ['keywords_example']}) # GenerateKeywordHistoricalMetricsRequest | 

begin
  # Get historical keyword metrics
  result = api_instance.generate_keyword_historical_metrics(generate_keyword_historical_metrics_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdInsightsApi->generate_keyword_historical_metrics: #{e}"
end
```

#### Using the generate_keyword_historical_metrics_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GenerateKeywordHistoricalMetrics200Response>, Integer, Hash)> generate_keyword_historical_metrics_with_http_info(generate_keyword_historical_metrics_request)

```ruby
begin
  # Get historical keyword metrics
  data, status_code, headers = api_instance.generate_keyword_historical_metrics_with_http_info(generate_keyword_historical_metrics_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GenerateKeywordHistoricalMetrics200Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdInsightsApi->generate_keyword_historical_metrics_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **generate_keyword_historical_metrics_request** | [**GenerateKeywordHistoricalMetricsRequest**](GenerateKeywordHistoricalMetricsRequest.md) |  |  |

### Return type

[**GenerateKeywordHistoricalMetrics200Response**](GenerateKeywordHistoricalMetrics200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## generate_keyword_ideas

> <GenerateKeywordIdeas200Response> generate_keyword_ideas(generate_keyword_ideas_request)

Generate keyword ideas

Suggests new keywords from seed keywords or a website using Google Keyword Planner, with search volume, competition and bid estimates.  Google Ads only. Runs Keyword Planner's generateKeywordIdeas from seed keywords, a seed URL, or both, returning idea rows verbatim (avgMonthlySearches, competition, competitionIndex, top-of-page bid micros, monthlySearchVolumes). Counters are int64s encoded as strings; bid values are micros of the account currency. Omitting `countries` targets worldwide. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdInsightsApi.new
generate_keyword_ideas_request = Zernio::GenerateKeywordIdeasRequest.new({account_id: 'account_id_example'}) # GenerateKeywordIdeasRequest | 

begin
  # Generate keyword ideas
  result = api_instance.generate_keyword_ideas(generate_keyword_ideas_request)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdInsightsApi->generate_keyword_ideas: #{e}"
end
```

#### Using the generate_keyword_ideas_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GenerateKeywordIdeas200Response>, Integer, Hash)> generate_keyword_ideas_with_http_info(generate_keyword_ideas_request)

```ruby
begin
  # Generate keyword ideas
  data, status_code, headers = api_instance.generate_keyword_ideas_with_http_info(generate_keyword_ideas_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GenerateKeywordIdeas200Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdInsightsApi->generate_keyword_ideas_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **generate_keyword_ideas_request** | [**GenerateKeywordIdeasRequest**](GenerateKeywordIdeasRequest.md) |  |  |

### Return type

[**GenerateKeywordIdeas200Response**](GenerateKeywordIdeas200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## get_ad_analytics

> <AdAnalyticsResponse> get_ad_analytics(ad_id, opts)

Get ad analytics

Returns one ad's performance summary and daily timeline, with optional audience breakdowns on Meta, TikTok and LinkedIn.  It includes summary metrics, a daily timeline over the requested date range, and optional demographic breakdowns (Meta, TikTok and LinkedIn only). If no date range is provided, defaults to the last 90 days. Date range is capped at 730 days max.  ### History  When an ad account connects, Zernio imports its last 90 days of metrics.  - `summary` and `daily` come from those synced metrics, so they hold no data for days before that. - Breakdowns are read live from the platform over the requested range, so they are not limited by the import.  When the ad belongs to an ad account on Meta, Google, Microsoft, Pinterest, LinkedIn, Snapchat, Reddit, X, TikTok or OpenAI, a range reaching further back answers `202` with `backfillPending: true` and the covered part, while the older days are imported in the background. Repeat the request until it returns 200.  How far back: 730 days on Meta, Google, Microsoft, Pinterest, LinkedIn and Snapchat, 400 on Reddit and X, 365 on TikTok and 360 on OpenAI. Other platforms never return `202`.  The newer way to read this is `GET /v1/metrics/ads`, which reads up to 100 ads in one request, or one ad day by day with `granularity=day`. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdInsightsApi.new
ad_id = 'ad_id_example' # String | The Zernio ad id (`_id` in `GET /v1/ads`). A platform's own ad id is refused: `GET /v1/ads?platformAdId=...` returns the ad with its `_id`.
opts = {
  from_date: Date.parse('2013-10-20'), # Date | Start of date range (YYYY-MM-DD). Defaults to 90 days ago.
  to_date: Date.parse('2013-10-20'), # Date | End of date range (YYYY-MM-DD). Defaults to today. Max 730-day range.
  breakdowns: 'breakdowns_example' # String | Comma-separated breakdown dimensions.  - **Meta**: age, gender, country, publisher_platform, device_platform, region, platform_position, impression_device, video_asset, image_asset, body_asset, title_asset. - **TikTok**: gender, age, country (or country_code), publisher_platform (or platform), ac, language, placement. TikTok serves at most 365 days per breakdown, so a longer range is read over its last 365 days and `analytics.breakdownsRange` says which window. - **LinkedIn** (firmographics): job_title, job_function, seniority, industry, company, company_size, country, region. Rows carry the raw pivot `value` plus a resolved `name`. Data is aggregated over the whole range, delayed 12-24h, and omits segments with fewer than 3 events.  **Errors:**  - A known dimension the platform cannot break down by is listed in `analytics.unsupportedBreakdowns` instead of being dropped (with guidance in `analytics.breakdownHints` where there is an alternative); the rest of the response is unchanged. - An unknown name returns 400. - A TikTok dimension that fails is listed in `analytics.breakdownErrors` and the response stays 200. - Metrics TikTok refuses for a dimension are listed in `analytics.breakdownDroppedMetrics`, and the row values derived from them are null. 
}

begin
  # Get ad analytics
  result = api_instance.get_ad_analytics(ad_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdInsightsApi->get_ad_analytics: #{e}"
end
```

#### Using the get_ad_analytics_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AdAnalyticsResponse>, Integer, Hash)> get_ad_analytics_with_http_info(ad_id, opts)

```ruby
begin
  # Get ad analytics
  data, status_code, headers = api_instance.get_ad_analytics_with_http_info(ad_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AdAnalyticsResponse>
rescue Zernio::ApiError => e
  puts "Error when calling AdInsightsApi->get_ad_analytics_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **ad_id** | **String** | The Zernio ad id (&#x60;_id&#x60; in &#x60;GET /v1/ads&#x60;). A platform&#39;s own ad id is refused: &#x60;GET /v1/ads?platformAdId&#x3D;...&#x60; returns the ad with its &#x60;_id&#x60;. |  |
| **from_date** | **Date** | Start of date range (YYYY-MM-DD). Defaults to 90 days ago. | [optional] |
| **to_date** | **Date** | End of date range (YYYY-MM-DD). Defaults to today. Max 730-day range. | [optional] |
| **breakdowns** | **String** | Comma-separated breakdown dimensions.  - **Meta**: age, gender, country, publisher_platform, device_platform, region, platform_position, impression_device, video_asset, image_asset, body_asset, title_asset. - **TikTok**: gender, age, country (or country_code), publisher_platform (or platform), ac, language, placement. TikTok serves at most 365 days per breakdown, so a longer range is read over its last 365 days and &#x60;analytics.breakdownsRange&#x60; says which window. - **LinkedIn** (firmographics): job_title, job_function, seniority, industry, company, company_size, country, region. Rows carry the raw pivot &#x60;value&#x60; plus a resolved &#x60;name&#x60;. Data is aggregated over the whole range, delayed 12-24h, and omits segments with fewer than 3 events.  **Errors:**  - A known dimension the platform cannot break down by is listed in &#x60;analytics.unsupportedBreakdowns&#x60; instead of being dropped (with guidance in &#x60;analytics.breakdownHints&#x60; where there is an alternative); the rest of the response is unchanged. - An unknown name returns 400. - A TikTok dimension that fails is listed in &#x60;analytics.breakdownErrors&#x60; and the response stays 200. - Metrics TikTok refuses for a dimension are listed in &#x60;analytics.breakdownDroppedMetrics&#x60;, and the row values derived from them are null.  | [optional] |

### Return type

[**AdAnalyticsResponse**](AdAnalyticsResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_ad_insights_report

> <GetAdInsightsReport200Response> get_ad_insights_report(report_run_id, account_id, opts)

Poll an async insights report run

Checks progress of a background Meta insights report and returns its results once it has finished.  Status and results for a report run created via POST /v1/ads/insights/reports. While the job runs, returns `status` and `percentCompletion`. Once `status` is \"Job Completed\" the response also carries a `data` page, cursor-paginated via `limit` / `after`. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdInsightsApi.new
report_run_id = 'report_run_id_example' # String | 
account_id = 'account_id_example' # String | Zernio SocialAccount id used to resolve the Meta token (must be the same connection that created the run).
opts = {
  limit: 56, # Integer | 
  after: 'after_example' # String | 
}

begin
  # Poll an async insights report run
  result = api_instance.get_ad_insights_report(report_run_id, account_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdInsightsApi->get_ad_insights_report: #{e}"
end
```

#### Using the get_ad_insights_report_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetAdInsightsReport200Response>, Integer, Hash)> get_ad_insights_report_with_http_info(report_run_id, account_id, opts)

```ruby
begin
  # Poll an async insights report run
  data, status_code, headers = api_instance.get_ad_insights_report_with_http_info(report_run_id, account_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetAdInsightsReport200Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdInsightsApi->get_ad_insights_report_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **report_run_id** | **String** |  |  |
| **account_id** | **String** | Zernio SocialAccount id used to resolve the Meta token (must be the same connection that created the run). |  |
| **limit** | **Integer** |  | [optional][default to 25] |
| **after** | **String** |  | [optional] |

### Return type

[**GetAdInsightsReport200Response**](GetAdInsightsReport200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_ads_search_terms

> <GetAdsSearchTerms200Response> get_ads_search_terms(account_id, opts)

Search terms report

Shows the actual searches that triggered your Google Ads or Apple Ads ads, with spend and results, so you can spot wasted spend and add negative keywords.  Each row is a search query with its matched-keyword status and spend metrics: the raw material for wasted-spend analysis and negative-keyword lists.  Both networks default to the last 30 days.  ### Google Ads  - Reads Google's `search_term_view`, cached for the quota window. - Rows are ordered by cost, descending. - Draws on the shared Google Ads operations budget.  The response carries `cachedAt` and `stale`, set when a quota-exhausted call falls back to the last-good copy instead of a live read.  ### Apple Ads  On an Apple Ads connection the rows are App Store searches from Apple's search term report, read live per campaign and returned in one page: `cachedAt` is null, `stale` false and `paging.nextPageToken` null. `adAccountId` is required.  - `status` is `ADDED` when the keyword that matched the search is the term itself, otherwise `NONE`. - `matchSource` is `TARGETED` (a keyword) or `AUTO` (Search Match). - `clicks` are taps and `conversions` installs. - Apple groups searches too rare to show into a row with no `searchTerm`. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdInsightsApi.new
account_id = 'account_id_example' # String | Google Ads or Apple Ads SocialAccount id.
opts = {
  ad_account_id: 'ad_account_id_example', # String | Platform ad account ID: the Google customer ID (digits only), which defaults to the account's connected customer, or the Apple Ads ad account ID, required on Apple Ads.
  customer_id: 'customer_id_example', # String | Alias of adAccountId, kept for existing callers
  from_date: Date.parse('2013-10-20'), # Date | Defaults to 30 days ago.
  to_date: Date.parse('2013-10-20'), # Date | Defaults to today.
  campaign_id: 'campaign_id_example', # String | Numeric campaign id filter.
  ad_set_id: 'ad_set_id_example', # String | Platform ad set ID (the ad group). Same value as adSetId on listAdKeywords and /ad-sets/{adSetId}/assets.
  ad_group_id: 'ad_group_id_example', # String | Alias of adSetId, kept for existing callers.
  page_token: 'page_token_example' # String | Cursor from paging.nextPageToken of the previous page.
}

begin
  # Search terms report
  result = api_instance.get_ads_search_terms(account_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdInsightsApi->get_ads_search_terms: #{e}"
end
```

#### Using the get_ads_search_terms_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetAdsSearchTerms200Response>, Integer, Hash)> get_ads_search_terms_with_http_info(account_id, opts)

```ruby
begin
  # Search terms report
  data, status_code, headers = api_instance.get_ads_search_terms_with_http_info(account_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetAdsSearchTerms200Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdInsightsApi->get_ads_search_terms_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | Google Ads or Apple Ads SocialAccount id. |  |
| **ad_account_id** | **String** | Platform ad account ID: the Google customer ID (digits only), which defaults to the account&#39;s connected customer, or the Apple Ads ad account ID, required on Apple Ads. | [optional] |
| **customer_id** | **String** | Alias of adAccountId, kept for existing callers | [optional] |
| **from_date** | **Date** | Defaults to 30 days ago. | [optional] |
| **to_date** | **Date** | Defaults to today. | [optional] |
| **campaign_id** | **String** | Numeric campaign id filter. | [optional] |
| **ad_set_id** | **String** | Platform ad set ID (the ad group). Same value as adSetId on listAdKeywords and /ad-sets/{adSetId}/assets. | [optional] |
| **ad_group_id** | **String** | Alias of adSetId, kept for existing callers. | [optional] |
| **page_token** | **String** | Cursor from paging.nextPageToken of the previous page. | [optional] |

### Return type

[**GetAdsSearchTerms200Response**](GetAdsSearchTerms200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_campaign_analytics

> <CampaignAnalyticsResponse> get_campaign_analytics(campaign_id, opts)

Get campaign analytics

Returns a campaign's performance summary and daily timeline, with optional breakdowns by age, gender and other audience dimensions.  One call returns analytics for a whole campaign:  - summary metrics - a daily timeline over the requested date range (summed across the campaign's ads) - optional demographic breakdowns  Breakdowns are fetched live from Meta, TikTok or LinkedIn at the campaign level (one call per dimension, no per-ad fan-out). So an agency dashboard gets campaign-level age/gender/placement/etc. without summing thousands of per-ad reads.  `campaignId` is the platform campaign id; pass `platform` when a campaign id could be ambiguous across platforms.  If no date range is provided, it defaults to the last 90 days. The date range is capped at 730 days max.  ### History  When an ad account connects, Zernio imports its last 90 days of metrics. `summary` and `daily` come from those synced metrics, so they hold no data for days before that.  Breakdowns and Google's impression share are read live from the platform over the requested range, so they are not limited by the import.  When the campaign belongs to an ad account on Meta, Google, Microsoft, Pinterest, LinkedIn, Snapchat, Reddit, X, TikTok or OpenAI, a range reaching further back answers `202` with `backfillPending: true` and the covered part. The older days are imported in the background; repeat the request until it returns 200.  How far back: 730 days on Meta, Google, Microsoft, Pinterest, LinkedIn and Snapchat, 400 on Reddit and X, 365 on TikTok and 360 on OpenAI. Other platforms never return `202`.  ### Google impression share  Google adds these under analytics.summary for the requested inclusive range:  - searchImpressionShare - searchBudgetLostImpressionShare - searchRankLostImpressionShare - searchTopImpressionShare - searchAbsoluteTopImpressionShare  These ratios are queried together without daily segmentation and cached for 10 minutes. Unavailable values are null. analytics.impressionShareCache reports cachedAt and stale independently of synced metrics. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdInsightsApi.new
campaign_id = 'campaign_id_example' # String | Platform campaign id (platformCampaignId).
opts = {
  platform: 'platform_example', # String | Disambiguate when the campaign id exists across platforms (e.g. facebook, instagram).
  from_date: Date.parse('2013-10-20'), # Date | Start of date range (YYYY-MM-DD). Defaults to 90 days ago.
  to_date: Date.parse('2013-10-20'), # Date | End of date range (YYYY-MM-DD). Defaults to today. Max 730-day range.
  breakdowns: 'breakdowns_example' # String | Comma-separated breakdown dimensions.  - **Meta**: age, gender, country, publisher_platform, device_platform, region, platform_position, impression_device, video_asset, image_asset, body_asset, title_asset. - **TikTok**: gender, age, country (or country_code), publisher_platform (or platform), ac, language, placement. TikTok serves at most 365 days per breakdown, so a longer range is read over its last 365 days and `analytics.breakdownsRange` says which window. - **LinkedIn** (firmographics): job_title, job_function, seniority, industry, company, company_size, country, region. Rows carry the raw pivot `value` plus a resolved `name`. Aggregated over the whole range, delayed 12-24h, omitting segments with fewer than 3 events.  **Errors and gaps:**  - A known dimension the platform cannot break down by is listed in `analytics.unsupportedBreakdowns` instead of dropped (with guidance in `analytics.breakdownHints` where an alternative exists); the rest of the response is unchanged. - An unknown name returns 400. - A TikTok dimension that fails is listed in `analytics.breakdownErrors` and the response stays 200. - Metrics TikTok refuses for a dimension are listed in `analytics.breakdownDroppedMetrics`, and row values derived from them are null. 
}

begin
  # Get campaign analytics
  result = api_instance.get_campaign_analytics(campaign_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdInsightsApi->get_campaign_analytics: #{e}"
end
```

#### Using the get_campaign_analytics_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CampaignAnalyticsResponse>, Integer, Hash)> get_campaign_analytics_with_http_info(campaign_id, opts)

```ruby
begin
  # Get campaign analytics
  data, status_code, headers = api_instance.get_campaign_analytics_with_http_info(campaign_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CampaignAnalyticsResponse>
rescue Zernio::ApiError => e
  puts "Error when calling AdInsightsApi->get_campaign_analytics_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **campaign_id** | **String** | Platform campaign id (platformCampaignId). |  |
| **platform** | **String** | Disambiguate when the campaign id exists across platforms (e.g. facebook, instagram). | [optional] |
| **from_date** | **Date** | Start of date range (YYYY-MM-DD). Defaults to 90 days ago. | [optional] |
| **to_date** | **Date** | End of date range (YYYY-MM-DD). Defaults to today. Max 730-day range. | [optional] |
| **breakdowns** | **String** | Comma-separated breakdown dimensions.  - **Meta**: age, gender, country, publisher_platform, device_platform, region, platform_position, impression_device, video_asset, image_asset, body_asset, title_asset. - **TikTok**: gender, age, country (or country_code), publisher_platform (or platform), ac, language, placement. TikTok serves at most 365 days per breakdown, so a longer range is read over its last 365 days and &#x60;analytics.breakdownsRange&#x60; says which window. - **LinkedIn** (firmographics): job_title, job_function, seniority, industry, company, company_size, country, region. Rows carry the raw pivot &#x60;value&#x60; plus a resolved &#x60;name&#x60;. Aggregated over the whole range, delayed 12-24h, omitting segments with fewer than 3 events.  **Errors and gaps:**  - A known dimension the platform cannot break down by is listed in &#x60;analytics.unsupportedBreakdowns&#x60; instead of dropped (with guidance in &#x60;analytics.breakdownHints&#x60; where an alternative exists); the rest of the response is unchanged. - An unknown name returns 400. - A TikTok dimension that fails is listed in &#x60;analytics.breakdownErrors&#x60; and the response stays 200. - Metrics TikTok refuses for a dimension are listed in &#x60;analytics.breakdownDroppedMetrics&#x60;, and row values derived from them are null.  | [optional] |

### Return type

[**CampaignAnalyticsResponse**](CampaignAnalyticsResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_tik_tok_smart_plus_material_report

> <GetTikTokSmartPlusMaterialReport200Response> get_tik_tok_smart_plus_material_report(account_id, ad_account_id, start_date, end_date, opts)

Per-creative performance inside TikTok Smart+ ads

Breaks a Smart+ ad (or ad group) down by creative material, one row per Spark post, video or image, from TikTok's Smart+ material report. For a Spark post `tiktokItemId` is the TikTok post id.  ### Metrics  Conversion metrics are TikTok web (pixel) events. `purchases`, `purchaseValue` and `roas` come from Complete Payment, or from Place an Order (legacy ON_WEB_ORDER pixels) when that reports more; the two are never summed.  Metrics TikTok returns empty come back as null.  ### Rows  TikTok allows two dimensions per report, so rows are keyed by the Smart+ ad (`level=ad`) or by the ad group (`level=adGroup`), not both.  - At `level=ad` a row is identified by `smartPlusAdId` + `materialId`. - At `level=adGroup` a row is identified by `adGroupId` + `materialId`.  Each row appears once across all pages.  ### Sorting and paging  Rows are sorted by `spend` descending, then the Smart+ ad or ad group id, then `materialId`.  The full result is cached for 10 minutes per account, advertiser and query. So pages read within that window are consistent and `totalRows` counts distinct rows.  ### How rows are read  - When the unfiltered report fits one page (100 rows or fewer), it is served as is. - When the result spans more than one TikTok page, it is read per Smart+ ad (or ad group) listed on the advertiser, every status included. Those reads can return more rows than TikTok's unfiltered report declares, so `totalRows` can be larger than that count.  ### Short reads  Each TikTok read is checked against the row count it declares itself, and a short read is retried once.  - A shortfall of at most 2 rows (or 1% of the rows, whichever is more) is served with `missingRows` set to that number. - A larger one answers 502 instead of a short result. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdInsightsApi.new
account_id = 'account_id_example' # String | A tiktok or tiktokads account ID
ad_account_id = 'ad_account_id_example' # String | TikTok advertiser ID
start_date = Date.parse('2013-10-20') # Date | YYYY-MM-DD, in the advertiser's time zone
end_date = Date.parse('2013-10-20') # Date | YYYY-MM-DD, on or after startDate
opts = {
  level: 'ad', # String | Key each row by Smart+ ad or by ad group
  smart_plus_ad_ids: 'smart_plus_ad_ids_example', # String | Comma-separated Smart+ ad ids to filter by (up to 100)
  ad_group_ids: 'ad_group_ids_example', # String | Comma-separated ad group ids to filter by (up to 100)
  page: 56, # Integer | 
  page_size: 56 # Integer | 
}

begin
  # Per-creative performance inside TikTok Smart+ ads
  result = api_instance.get_tik_tok_smart_plus_material_report(account_id, ad_account_id, start_date, end_date, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdInsightsApi->get_tik_tok_smart_plus_material_report: #{e}"
end
```

#### Using the get_tik_tok_smart_plus_material_report_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetTikTokSmartPlusMaterialReport200Response>, Integer, Hash)> get_tik_tok_smart_plus_material_report_with_http_info(account_id, ad_account_id, start_date, end_date, opts)

```ruby
begin
  # Per-creative performance inside TikTok Smart+ ads
  data, status_code, headers = api_instance.get_tik_tok_smart_plus_material_report_with_http_info(account_id, ad_account_id, start_date, end_date, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetTikTokSmartPlusMaterialReport200Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdInsightsApi->get_tik_tok_smart_plus_material_report_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | A tiktok or tiktokads account ID |  |
| **ad_account_id** | **String** | TikTok advertiser ID |  |
| **start_date** | **Date** | YYYY-MM-DD, in the advertiser&#39;s time zone |  |
| **end_date** | **Date** | YYYY-MM-DD, on or after startDate |  |
| **level** | **String** | Key each row by Smart+ ad or by ad group | [optional][default to &#39;ad&#39;] |
| **smart_plus_ad_ids** | **String** | Comma-separated Smart+ ad ids to filter by (up to 100) | [optional] |
| **ad_group_ids** | **String** | Comma-separated ad group ids to filter by (up to 100) | [optional] |
| **page** | **Integer** |  | [optional][default to 1] |
| **page_size** | **Integer** |  | [optional][default to 100] |

### Return type

[**GetTikTokSmartPlusMaterialReport200Response**](GetTikTokSmartPlusMaterialReport200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_local_services_lead_conversations

> <ListLocalServicesLeadConversations200Response> list_local_services_lead_conversations(lead_id, account_id, opts)

List lead conversations

Shows the calls (with recordings) and messages exchanged with one Google Local Services lead, oldest first.  Conversation entries of one Local Services lead: phone calls (duration, recording URL) and messages (text, attachment URLs), oldest first. Read live from `local_services_lead_conversation`, always scoped to a single lead. Call-recording URLs require read access on the Google Ads account. Draws on the shared Google Ads operations budget.

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdInsightsApi.new
lead_id = 'lead_id_example' # String | Numeric lead id from /v1/ads/local-services/leads.
account_id = 'account_id_example' # String | Google ads SocialAccount id.
opts = {
  ad_account_id: 'ad_account_id_example', # String | Platform ad account ID (Google customer ID, digits only). Defaults to the account's connected customer.
  customer_id: 'customer_id_example', # String | Alias of adAccountId, kept for existing callers
  page_token: 'page_token_example' # String | Cursor from paging.nextPageToken of the previous page.
}

begin
  # List lead conversations
  result = api_instance.list_local_services_lead_conversations(lead_id, account_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdInsightsApi->list_local_services_lead_conversations: #{e}"
end
```

#### Using the list_local_services_lead_conversations_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListLocalServicesLeadConversations200Response>, Integer, Hash)> list_local_services_lead_conversations_with_http_info(lead_id, account_id, opts)

```ruby
begin
  # List lead conversations
  data, status_code, headers = api_instance.list_local_services_lead_conversations_with_http_info(lead_id, account_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListLocalServicesLeadConversations200Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdInsightsApi->list_local_services_lead_conversations_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **lead_id** | **String** | Numeric lead id from /v1/ads/local-services/leads. |  |
| **account_id** | **String** | Google ads SocialAccount id. |  |
| **ad_account_id** | **String** | Platform ad account ID (Google customer ID, digits only). Defaults to the account&#39;s connected customer. | [optional] |
| **customer_id** | **String** | Alias of adAccountId, kept for existing callers | [optional] |
| **page_token** | **String** | Cursor from paging.nextPageToken of the previous page. | [optional] |

### Return type

[**ListLocalServicesLeadConversations200Response**](ListLocalServicesLeadConversations200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_local_services_leads

> <ListLocalServicesLeads200Response> list_local_services_leads(account_id, opts)

Google Local Services Ads leads

Lists the calls, messages and bookings your Google Local Services Ads generated, newest first.  Leads (phone calls, messages, bookings) are read live from Google's `local_services_lead` resource.  - No persistence: Google is the source of truth, and lead/credit statuses keep changing server-side. - Google never returns healthcare-category leads. - `WIPED_OUT` leads arrive with contact erased (`contact` is null). - Draws on the shared Google Ads operations budget. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdInsightsApi.new
account_id = 'account_id_example' # String | Google ads SocialAccount id.
opts = {
  ad_account_id: 'ad_account_id_example', # String | Platform ad account ID (Google customer ID, digits only). Defaults to the account's connected customer.
  customer_id: 'customer_id_example', # String | Alias of adAccountId, kept for existing callers
  from_date: Date.parse('2013-10-20'), # Date | Leads created at/after this day.
  to_date: Date.parse('2013-10-20'), # Date | Leads created at/before this day.
  lead_type: 'PHONE_CALL', # String | 
  lead_status: 'lead_status_example', # String | Google LocalServicesLeadStatus enum value (e.g. NEW, BOOKED, WIPED_OUT).
  charged_only: true, # Boolean | true = only leads Google charged for.
  page_token: 'page_token_example' # String | Cursor from paging.nextPageToken of the previous page.
}

begin
  # Google Local Services Ads leads
  result = api_instance.list_local_services_leads(account_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdInsightsApi->list_local_services_leads: #{e}"
end
```

#### Using the list_local_services_leads_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListLocalServicesLeads200Response>, Integer, Hash)> list_local_services_leads_with_http_info(account_id, opts)

```ruby
begin
  # Google Local Services Ads leads
  data, status_code, headers = api_instance.list_local_services_leads_with_http_info(account_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListLocalServicesLeads200Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdInsightsApi->list_local_services_leads_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | Google ads SocialAccount id. |  |
| **ad_account_id** | **String** | Platform ad account ID (Google customer ID, digits only). Defaults to the account&#39;s connected customer. | [optional] |
| **customer_id** | **String** | Alias of adAccountId, kept for existing callers | [optional] |
| **from_date** | **Date** | Leads created at/after this day. | [optional] |
| **to_date** | **Date** | Leads created at/before this day. | [optional] |
| **lead_type** | **String** |  | [optional] |
| **lead_status** | **String** | Google LocalServicesLeadStatus enum value (e.g. NEW, BOOKED, WIPED_OUT). | [optional] |
| **charged_only** | **Boolean** | true &#x3D; only leads Google charged for. | [optional] |
| **page_token** | **String** | Cursor from paging.nextPageToken of the previous page. | [optional] |

### Return type

[**ListLocalServicesLeads200Response**](ListLocalServicesLeads200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## query_ad_insights

> <QueryAdInsights200Response> query_ad_insights(account_id, opts)

Flexible live insights query

Runs a custom performance query against Meta, Google Ads or TikTok and returns the platform's rows as is, for reports the fixed endpoints don't cover. The account's platform picks the contract.  ### Meta (facebook/instagram)  Forwards caller-chosen `fields`, `breakdowns` and `filtering` to any Meta insights node and returns Meta's rows verbatim.  - `objectId` (required) selects the node. - `level` sets row granularity.  Semantic validation is Meta's: an unknown field or invalid breakdown combination returns a 400 carrying Meta's message. For long ranges or agency-scale accounts, prefer the async variant (POST /v1/ads/insights/reports).  ### Google Ads (googleads)  Raw GAQL passthrough. Send any read-only GAQL SELECT via `query` (campaign/keyword/search-term/geo/demographic/asset/shopping resources, `change_event`, any `segments.*`). Rows come back verbatim (camelCase, counters as strings).  - Results are paged at a fixed 10,000 rows; follow `paging.nextPageToken` with `pageToken`. - `adAccountId` (alias `customerId`) is only needed when the connection has several Google Ads accounts.  Semantic validation is Google's: an invalid query returns a 400 carrying Google's message (note: selecting `segments.date` requires a finite date filter).  #### GAQL version  Queries run against Google Ads API **v25**, so write GAQL against the v25 field reference. One exception is translated for backward compatibility:  - The legacy `campaign.start_date` / `campaign.end_date` (removed by Google in v23) are rewritten to `campaign.start_date_time` / `campaign.end_date_time`. - Rows still carry `campaign.startDate` / `campaign.endDate` as `YYYY-MM-DD`. - In WHERE, `=`, `<`, `<=`, `>`, `>=`, `BETWEEN` and `IS [NOT] NULL` against a `'YYYY-MM-DD'` literal are translated; any other form returns Google's 400.  New code should select the `_date_time` fields directly.  ### TikTok (tiktok/tiktokads)  Passthrough of TikTok's synchronous report (`/report/integrated/get/`). Send:  - `adAccountId` - `dataLevel` - `dimensions` - `metrics` - `fromDate`/`toDate` (TikTok caps the span at 365 days) - optionally `filtering`, in the same `[{\"field\", \"operator\", \"value\"}]` shape as Meta (operator is TikTok's `filter_type`, e.g. `IN`; array values are JSON-encoded for TikTok)  Rows come back verbatim as `{ dimensions, metrics }` with page-number paging.  #### De-duplicated reach across a set of campaigns, ad groups or ads  Filter the set and group by `country_code` instead of the entity id. TikTok then counts each person once across the whole set and range, per country.  Example, two campaigns for a month:  `dataLevel=AUCTION_CAMPAIGN&dimensions=country_code&metrics=reach,impressions,frequency&fromDate=2026-09-01&toDate=2026-09-30&filtering=[{\"field\":\"campaign_ids\",\"operator\":\"IN\",\"value\":[\"1876574798182050\",\"1876575504573650\"]}]`  - For a set of ads use `dataLevel=AUCTION_AD` with `ad_ids`. - A filter on a finer entity than `dataLevel` (e.g. `ad_ids` at `AUCTION_CAMPAIGN`) returns 400: TikTok would otherwise widen it to every parent entity containing those ids. - `AUCTION_ADVERTISER` rejects entity filters.  When the set delivers in several countries, reach is per country: summing the rows counts a person reached in two countries twice. 

### Examples

```ruby
require 'time'
require 'zernio-sdk'
# setup authorization
Zernio.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Zernio::AdInsightsApi.new
account_id = 'account_id_example' # String | Zernio SocialAccount id (posting or ads variant); its platform selects the Meta, Google or TikTok contract.
opts = {
  object_id: 'object_id_example', # String | Meta only (required there): insights node (act_<n>, campaign id, ad set id or ad id).
  query: 'query_example', # String | Google only (required there): the GAQL SELECT statement to run.
  ad_account_id: 'ad_account_id_example', # String | Google: platform ad account ID (Google customer ID, digits only) when the connection has several Google Ads accounts. TikTok (required there): the advertiser id.
  report_type: 'BASIC', # String | TikTok only: report_type.
  data_level: 'AUCTION_ADVERTISER', # String | TikTok only (required there): data_level.
  dimensions: 'dimensions_example', # String | TikTok only (required there): 1-4 comma-separated TikTok dimensions (e.g. country_code, campaign_id, stat_time_day).
  metrics: 'metrics_example', # String | TikTok only (required there): comma-separated TikTok metrics (e.g. reach,impressions,frequency,spend).
  page: 56, # Integer | TikTok only: page number.
  page_size: 56, # Integer | TikTok only: rows per page.
  customer_id: 'customer_id_example', # String | Alias of adAccountId, kept for existing callers
  page_token: 'page_token_example', # String | Google only: cursor from paging.nextPageToken of the previous page.
  level: 'ad', # String | Row granularity
  fields: 'fields_example', # String | Comma-separated Graph insights fields (e.g. spend,impressions,frequency,website_purchase_roas). Omitted = Meta's default set.
  breakdowns: 'breakdowns_example', # String | Meta only: comma-separated Graph breakdowns (e.g. age,gender or publisher_platform). Returns 400 on TikTok (add the breakdown to dimensions with reportType=AUDIENCE, e.g. dimensions=campaign_id,placement) and on Google (select segments.* in the query).
  action_breakdowns: 'action_breakdowns_example', # String | Comma-separated Graph action breakdowns; segments the actions[] arrays in each row. Pass `none` to clear Meta's default action_type breakdown, required to combine some non-action breakdowns such as instagram_ads_follow_type (otherwise Meta returns a (#100) invalid-combination error).
  action_attribution_windows: 'action_attribution_windows_example', # String | Comma-separated Meta attribution windows. Action values are returned keyed per window.
  action_report_time: 'action_report_time_example', # String | When actions are counted: impression, conversion or mixed.
  use_unified_attribution_setting: true, # Boolean | Use the ad sets' own attribution settings for action counting.
  filtering: 'filtering_example', # String | JSON array of filter objects: [{\"field\", \"operator\", \"value\"}]. Applied server-side by Meta or TikTok (TikTok fields e.g. campaign_ids, adgroup_ids, ad_ids).
  date_preset: 'date_preset_example', # String | Meta date_preset (e.g. last_7d, last_30d, this_month). Mutually exclusive with fromDate/toDate.
  from_date: Date.parse('2013-10-20'), # Date | Start of range (YYYY-MM-DD); requires toDate. Required on TikTok.
  to_date: Date.parse('2013-10-20'), # Date | End of range (YYYY-MM-DD); requires fromDate.
  time_increment: 'time_increment_example', # String | Days per row (1-90), monthly, or all_days.
  limit: 56, # Integer | Rows per page
  after: 'after_example' # String | Cursor from paging.after of the previous page.
}

begin
  # Flexible live insights query
  result = api_instance.query_ad_insights(account_id, opts)
  p result
rescue Zernio::ApiError => e
  puts "Error when calling AdInsightsApi->query_ad_insights: #{e}"
end
```

#### Using the query_ad_insights_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<QueryAdInsights200Response>, Integer, Hash)> query_ad_insights_with_http_info(account_id, opts)

```ruby
begin
  # Flexible live insights query
  data, status_code, headers = api_instance.query_ad_insights_with_http_info(account_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <QueryAdInsights200Response>
rescue Zernio::ApiError => e
  puts "Error when calling AdInsightsApi->query_ad_insights_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** | Zernio SocialAccount id (posting or ads variant); its platform selects the Meta, Google or TikTok contract. |  |
| **object_id** | **String** | Meta only (required there): insights node (act_&lt;n&gt;, campaign id, ad set id or ad id). | [optional] |
| **query** | **String** | Google only (required there): the GAQL SELECT statement to run. | [optional] |
| **ad_account_id** | **String** | Google: platform ad account ID (Google customer ID, digits only) when the connection has several Google Ads accounts. TikTok (required there): the advertiser id. | [optional] |
| **report_type** | **String** | TikTok only: report_type. | [optional][default to &#39;BASIC&#39;] |
| **data_level** | **String** | TikTok only (required there): data_level. | [optional] |
| **dimensions** | **String** | TikTok only (required there): 1-4 comma-separated TikTok dimensions (e.g. country_code, campaign_id, stat_time_day). | [optional] |
| **metrics** | **String** | TikTok only (required there): comma-separated TikTok metrics (e.g. reach,impressions,frequency,spend). | [optional] |
| **page** | **Integer** | TikTok only: page number. | [optional][default to 1] |
| **page_size** | **Integer** | TikTok only: rows per page. | [optional][default to 100] |
| **customer_id** | **String** | Alias of adAccountId, kept for existing callers | [optional] |
| **page_token** | **String** | Google only: cursor from paging.nextPageToken of the previous page. | [optional] |
| **level** | **String** | Row granularity | [optional] |
| **fields** | **String** | Comma-separated Graph insights fields (e.g. spend,impressions,frequency,website_purchase_roas). Omitted &#x3D; Meta&#39;s default set. | [optional] |
| **breakdowns** | **String** | Meta only: comma-separated Graph breakdowns (e.g. age,gender or publisher_platform). Returns 400 on TikTok (add the breakdown to dimensions with reportType&#x3D;AUDIENCE, e.g. dimensions&#x3D;campaign_id,placement) and on Google (select segments.* in the query). | [optional] |
| **action_breakdowns** | **String** | Comma-separated Graph action breakdowns; segments the actions[] arrays in each row. Pass &#x60;none&#x60; to clear Meta&#39;s default action_type breakdown, required to combine some non-action breakdowns such as instagram_ads_follow_type (otherwise Meta returns a (#100) invalid-combination error). | [optional] |
| **action_attribution_windows** | **String** | Comma-separated Meta attribution windows. Action values are returned keyed per window. | [optional] |
| **action_report_time** | **String** | When actions are counted: impression, conversion or mixed. | [optional] |
| **use_unified_attribution_setting** | **Boolean** | Use the ad sets&#39; own attribution settings for action counting. | [optional] |
| **filtering** | **String** | JSON array of filter objects: [{\&quot;field\&quot;, \&quot;operator\&quot;, \&quot;value\&quot;}]. Applied server-side by Meta or TikTok (TikTok fields e.g. campaign_ids, adgroup_ids, ad_ids). | [optional] |
| **date_preset** | **String** | Meta date_preset (e.g. last_7d, last_30d, this_month). Mutually exclusive with fromDate/toDate. | [optional] |
| **from_date** | **Date** | Start of range (YYYY-MM-DD); requires toDate. Required on TikTok. | [optional] |
| **to_date** | **Date** | End of range (YYYY-MM-DD); requires fromDate. | [optional] |
| **time_increment** | **String** | Days per row (1-90), monthly, or all_days. | [optional] |
| **limit** | **Integer** | Rows per page | [optional][default to 25] |
| **after** | **String** | Cursor from paging.after of the previous page. | [optional] |

### Return type

[**QueryAdInsights200Response**](QueryAdInsights200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

