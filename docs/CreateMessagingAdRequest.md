# Zernio::CreateMessagingAdRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **stage** | **Boolean** | Send true to store this write as a staged change instead of applying it. The response is &#x60;202&#x60; with the change, and POST /v1/ads/changes/{changeId}/confirm applies it later. Cannot be combined with &#x60;validateOnly&#x60;. | [optional] |
| **retry_on_server_error** | **Boolean** | When Meta answers a create with a 5xx and reading the parent back by name finds no such object, Zernio sends the create again (at most 3 POSTs per object, never for an object created ACTIVE) and reports it in &#x60;recoveredWrites&#x60;.  &#x60;false&#x60; never sends it again: the request fails with 502 and &#x60;details.unconfirmedWrite&#x60;, so you can check the parent yourself. One object found by name is still reused.  | [optional][default to true] |
| **creative_features** | **Hash&lt;String, String&gt;** | Meta enhancement settings for single or attached ads, and defaults for creatives[]. An item replaces the entire map, including with an empty object. | [optional] |
| **ai_disclosure** | **String** | Meta&#39;s \&quot;Ad includes media created or edited with AI\&quot; disclosure (the Ads Manager checkbox), stored on the creative as &#x60;generative_asset_spec.transparency_metadata.self_disclosure&#x60;, the same as on POST /v1/ads/create.  - OPT_IN: checks it. - OPT_OUT: explicitly declares no AI media. - Omitted: leaves Meta&#39;s default.  Top level only: applied to every creative this request builds (single, creatives[] and &#x60;adSetId&#x60; attach shapes). This sets the disclosure on the ad; whether and when the viewer-facing label renders is Meta&#39;s decision.  | [optional] |
| **tracking** | [**AdTracking**](AdTracking.md) |  | [optional] |
| **account_id** | **String** | Facebook or Instagram SocialAccount ID. |  |
| **ad_account_id** | **String** | Meta ad account ID, e.g. &#x60;act_123456789&#x60;. |  |
| **name** | **String** | Ad display name. Used to derive campaign / ad set names. On the multi-creative shape, each ad&#39;s Meta name gets a \&quot; #N\&quot; suffix (1-indexed) so Ads Manager shows them as a numbered batch.  |  |
| **campaign_name** | **String** | Exact name for the campaign this request provisions. Omitted keeps &#x60;&lt;name&gt; - Campaign&#x60;. Ignored with &#x60;adSetId&#x60; (the ad set already has a campaign). | [optional] |
| **ad_set_name** | **String** | Exact name for the ad set this request provisions. Omitted keeps &#x60;&lt;name&gt; - Ad Set&#x60;. Ignored with &#x60;adSetId&#x60;. | [optional] |
| **platform_post_id** | **String** | Messaging and CTWA only. Platform post or reel ID, the same input boostPost takes as platformPostId. Mutually exclusive with objectStoryId and fresh creative fields.  - Facebook IDs become object_story_id. - Instagram IDs become source_instagram_media_id, run as the media owner (resolved from the media on a Meta ads business-login connection, so no Instagram connection is needed).  | [optional] |
| **existing_post_id** | **String** | Alias of platformPostId, kept for existing callers. Sending both with different values is a 400. | [optional] |
| **object_story_id** | **String** | Messaging and CTWA only. Raw Facebook pageId_postId reference, used as object_story_id even with an Instagram account. Mutually exclusive with platformPostId and fresh creative fields. | [optional] |
| **page_id** | **String** | Facebook Page the ad runs as, when the connection was granted several Pages. Defaults to the Page bound to the connection. Any Page granted to the connection is accepted; other ids answer 400 listing the granted Pages. Same semantics as &#x60;pageId&#x60; on POST /v1/ads/create. | [optional] |
| **whatsapp_phone_number** | **String** | WhatsApp only. Optional E.164 number already paired with the Facebook Page. Omit to let Meta select the paired number.  - Sent to the creative CTA and, when creating a new ad set, its promoted_object. - Meta can accept the number yet create the ad set without it; the response then carries a &#x60;warnings&#x60; entry. - Attach requests do not change the existing ad set. - Stored as creative.whatsappPhoneNumber on every created ad.  | [optional] |
| **headline** | **String** | Single-creative shape only. Mutually exclusive with &#x60;creatives[]&#x60;. Required on a single image or video ad (including one built with &#x60;placementAssets&#x60;); not used by a &#x60;carouselCards&#x60; ad and not accepted with an existing post reference.  | [optional] |
| **body** | **String** | Primary text shown above the image / video. Single-creative shape only. Mutually exclusive with &#x60;creatives[]&#x60;.  | [optional] |
| **description** | **String** | Link description, independent of &#x60;headline&#x60; and &#x60;body&#x60;: Meta&#39;s &#x60;link_data.description&#x60;, &#x60;video_data.link_description&#x60; on video, and the shared description of a &#x60;placementAssets&#x60; feed.  Meta shows it mainly on Facebook Feed placements, under the headline, when there is room. Instagram, Stories, Reels and Messenger placements do not display it.  Also accepted per entry in &#x60;creatives[]&#x60;. Not allowed with an existing post creative.  | [optional] |
| **image_url** | **String** | Image asset for single-creative shape. Mutually exclusive with &#x60;video&#x60; and with &#x60;creatives[]&#x60;. Required on the single-creative shape if neither &#x60;video&#x60; nor an existing post reference is supplied.  | [optional] |
| **video** | [**CtwaAdRequestBodyVideo**](CtwaAdRequestBodyVideo.md) |  | [optional] |
| **welcome_message** | [**CtwaAdRequestBodyWelcomeMessage**](CtwaAdRequestBodyWelcomeMessage.md) |  | [optional] |
| **carousel_cards** | [**Array&lt;MessagingCarouselCard&gt;**](MessagingCarouselCard.md) | Messaging and CTWA only (a 400 on POST /v1/ads/call). A hand-built carousel of 2-10 image or video cards, sent to Meta in the given order as &#x60;link_data.child_attachments&#x60;.  - Meta may reorder cards for performance, since &#x60;multi_share_optimized&#x60; defaults to true; &#x60;optimizeCardOrder: false&#x60; keeps your order. - Every card (and the carousel) carries the destination&#39;s messaging call to action (WHATSAPP_MESSAGE, MESSAGE_PAGE or INSTAGRAM_MESSAGE), so a tap on any card opens the conversation. - Replaces &#x60;imageUrl&#x60; / &#x60;video&#x60; (sending either is a 400). - &#x60;body&#x60; is required as the primary text. &#x60;headline&#x60; is optional and only names the creative (each card has its own &#x60;headline&#x60;). A top-level &#x60;description&#x60; is a 400 (set it per card). - &#x60;welcomeMessage&#x60;, &#x60;whatsappPhoneNumber&#x60; and &#x60;destinations&#x60; apply as on a single-image ad. - Also a 400 with &#x60;placementAssets&#x60;, &#x60;platformPostId&#x60;, &#x60;existingPostId&#x60; or &#x60;objectStoryId&#x60;. - Single-creative shape; for &#x60;creatives[]&#x60; set it per entry.  | [optional] |
| **optimize_card_order** | **Boolean** | Only with &#x60;carouselCards&#x60; (a 400 without them). Single-creative shape; for &#x60;creatives[]&#x60; set it per entry. Sets the creative&#39;s &#x60;link_data.multi_share_optimized&#x60;.  - &#x60;false&#x60;: keeps the cards in the order given (up to 10, as with &#x60;true&#x60;). - &#x60;true&#x60;: lets Meta pick and reorder the cards for performance (up to 10). - Omitted: nothing is sent and Meta&#39;s default (&#x60;true&#x60;) applies.  | [optional] |
| **creatives** | [**Array&lt;CtwaAdRequestBodyCreativesInner&gt;**](CtwaAdRequestBodyCreativesInner.md) | Multi-creative shape: N CTWA ads under one campaign + one ad set, sharing budget and targeting. Fresh and existing creatives can be mixed.  Each entry supplies headline, body, and image/video, or a platformPostId or objectStoryId reference.  Mutually exclusive with the top-level single-creative fields (&#x60;headline&#x60; / &#x60;body&#x60; / &#x60;imageUrl&#x60; / &#x60;video&#x60;): setting both is a 400. This differs from &#x60;POST /v1/ads/create&#x60;, where the top-level fields are silently ignored in multi-creative mode.  | [optional] |
| **ad_set_id** | **String** | Attaches the creatives to this EXISTING messaging ad set instead of building a campaign, so the ad set keeps its learning phase. Its &#x60;destination_type&#x60; must match the ad&#39;s destination.  The ad set then owns budget, targeting and schedule, so these are rejected with a 400 alongside it: &#x60;budgetAmount&#x60;, &#x60;budgetType&#x60;, &#x60;budgetLevel&#x60;, &#x60;startDate&#x60;, &#x60;endDate&#x60;, &#x60;objective&#x60;, &#x60;campaignStatus&#x60;, &#x60;adSetStatus&#x60;, &#x60;existingCampaignId&#x60;, the special ad category fields, and every targeting field except &#x60;ageMin&#x60;, &#x60;ageMax&#x60;, &#x60;placements&#x60; and &#x60;advantageAudience&#x60;.  | [optional] |
| **existing_campaign_id** | **String** | Creates the new messaging ad set (and its ads) under this EXISTING Meta campaign instead of a new one, e.g. several audience ad sets under one campaign. To add ads to an existing ad set instead, use &#x60;adSetId&#x60;.  - The campaign&#39;s objective must be OUTCOME_ENGAGEMENT, OUTCOME_SALES or OUTCOME_LEADS (400 otherwise). - If the campaign has a campaign budget, omit &#x60;budgetAmount&#x60; and &#x60;budgetType&#x60; (400 if sent). Otherwise they are required and land on the new ad set. - &#x60;objective&#x60;, &#x60;campaignName&#x60;, &#x60;campaignStatus&#x60;, &#x60;budgetLevel&#x60;, &#x60;specialAdCategories&#x60;, &#x60;specialAdCategoryCountry&#x60; and &#x60;adSetId&#x60; are rejected alongside it.  | [optional] |
| **budget_level** | **String** | Where the budget lives. &#x60;adset&#x60; (default) puts it on the new ad set. &#x60;campaign&#x60; creates an Advantage campaign budget (CBO): the budget and bid strategy sit on the campaign and the ad set inherits them, same as POST /v1/ads/create. Not allowed with &#x60;adSetId&#x60; or &#x60;existingCampaignId&#x60;.  | [optional] |
| **budget_amount** | **Float** | Budget amount in the ad account&#39;s currency major units (e.g. dollars for USD, not cents). Must be &gt; 0. Required unless &#x60;adSetId&#x60; is set (the ad set owns it) or &#x60;existingCampaignId&#x60; names a campaign with a campaign budget.  | [optional] |
| **budget_type** | **String** | Required unless &#x60;adSetId&#x60; is set or &#x60;existingCampaignId&#x60; names a campaign with a campaign budget. &#x60;lifetime&#x60; requires &#x60;endDate&#x60;. | [optional] |
| **currency** | **String** | ISO 4217 currency code matching the ad account&#39;s currency (e.g. &#x60;USD&#x60;). Optional: Zernio resolves it from the ad account when omitted. The value selects the minor-unit exponent Zernio converts budget/bid amounts by before calling Meta (most currencies are cents; zero-decimal currencies like JPY/KRW are sent as-is).  | [optional] |
| **start_date** | **String** | When the ad set starts delivering. ISO 8601 date or date-time. A value with an offset (&#x60;2027-01-15T10:00:00+01:00&#x60;, &#x60;...Z&#x60;) is used as is; one without an offset (&#x60;2027-01-15T10:00:00&#x60;) is read in the ad account&#39;s timezone, and a date-only value starts at 00:00 local. Defaults to now.  | [optional] |
| **end_date** | **String** | ISO 8601 date or date-time, read like &#x60;startDate&#x60;; a date-only value ends at 23:59:59 local. Required when &#x60;budgetType&#x60; is &#x60;lifetime&#x60;.  | [optional] |
| **countries** | **Array&lt;String&gt;** | ISO 3166-1 alpha-2 country codes. Defaults to &#x60;[\&quot;US\&quot;]&#x60; only when no other geo (&#x60;cities&#x60;, &#x60;regions&#x60;, &#x60;zips&#x60;, &#x60;metros&#x60;, &#x60;customLocations&#x60;) is supplied.  | [optional] |
| **cities** | [**Array&lt;CtwaAdRequestBodyCitiesInner&gt;**](CtwaAdRequestBodyCitiesInner.md) | City-level geo targeting for local CTWA campaigns. Each entry maps to Meta&#39;s TargetingGeoLocationCity; &#x60;key&#x60; is Meta&#39;s city ID.  &#x60;radius&#x60; and &#x60;distance_unit&#x60; are coupled: set both or neither. Meta enforces a minimum city radius (~17 km / 10 mi); smaller values resolve to a 0-size audience and the ad fails at launch. For a tighter catchment use customLocations (lat/lng).  | [optional] |
| **regions** | [**Array&lt;CtwaAdRequestBodyRegionsInner&gt;**](CtwaAdRequestBodyRegionsInner.md) | Region / state-level geo targeting. &#x60;key&#x60; is Meta&#39;s region ID (lookupable via GET /v1/ads/targeting/search?type&#x3D;region).  | [optional] |
| **zips** | [**Array&lt;CtwaAdRequestBodyZipsInner&gt;**](CtwaAdRequestBodyZipsInner.md) | ZIP / postal-code geo targeting. &#x60;key&#x60; is the platform&#39;s postal id resolved via /v1/ads/targeting/search.  | [optional] |
| **metros** | [**Array&lt;CtwaAdRequestBodyZipsInner&gt;**](CtwaAdRequestBodyZipsInner.md) | DMA / metro-area geo targeting. &#x60;key&#x60; is Meta&#39;s metro id (e.g. &#x60;DMA:807&#x60;).  | [optional] |
| **country_groups** | **Array&lt;String&gt;** | Meta only. Continents and trade blocs (&#x60;geo_locations.country_groups&#x60;), for targeting a whole region without listing its countries. Combines with &#x60;countries&#x60; rather than replacing it, and is also accepted under &#x60;excludedLocations&#x60;. Discoverable via &#x60;GET /v1/ads/targeting/search?dimension&#x3D;geo&amp;geoType&#x3D;country_group&#x60;.  | [optional] |
| **custom_locations** | [**Array&lt;CreateStandaloneAdRequestCustomLocationsInner&gt;**](CreateStandaloneAdRequestCustomLocationsInner.md) | Point-radius geo (Meta &#x60;geo_locations.custom_locations&#x60;). Use for targeting a radius around a specific lat/long when no Meta city/region key fits. &#x60;distanceUnit&#x60; is required.  | [optional] |
| **age_min** | **Integer** |  | [optional] |
| **age_max** | **Integer** |  | [optional] |
| **interests** | [**Array&lt;CreateStandaloneAdRequestBehaviorsInner&gt;**](CreateStandaloneAdRequestBehaviorsInner.md) |  | [optional] |
| **audience_id** | **String** | Custom audience ID to target. | [optional] |
| **placements** | [**CtwaAdRequestBodyPlacements**](CtwaAdRequestBodyPlacements.md) |  | [optional] |
| **gender** | **String** | Restrict the audience by gender (Meta &#x60;genders&#x60;). Omit or send all for everyone; all is ignored in adSetId attach mode. Stored on the ad and read back in &#x60;targeting.gender&#x60;. | [optional] |
| **languages** | **Array&lt;String&gt;** | Audience languages (Meta &#x60;locales&#x60;). A bare ISO 639-1 code targets all regional variants (\&quot;en\&quot; &#x3D; all English), a region-qualified code a specific one (\&quot;en_GB\&quot;, \&quot;pt_BR\&quot;). Meta numeric locale ids (e.g. \&quot;24\&quot; for English UK) are also accepted. Unknown values are rejected. Same format as &#x60;targeting.languages&#x60; on POST /v1/ads/boost. | [optional] |
| **places** | [**Array&lt;CtwaAdRequestBodyPlacesInner&gt;**](CtwaAdRequestBodyPlacesInner.md) | Meta place keys (from GET /v1/ads/targeting/search). | [optional] |
| **neighborhoods** | [**Array&lt;CtwaAdRequestBodyPlacesInner&gt;**](CtwaAdRequestBodyPlacesInner.md) | Meta neighborhood keys (from GET /v1/ads/targeting/search). | [optional] |
| **excluded_locations** | **Hash&lt;String, Object&gt;** | Geo to exclude, same shape as POST /v1/ads/create (countries, countryGroups, regions, cities, zips, places, neighborhoods, customLocations). | [optional] |
| **behaviors** | [**Array&lt;CreateStandaloneAdRequestBehaviorsInner&gt;**](CreateStandaloneAdRequestBehaviorsInner.md) | Behavior ids from /v1/ads/targeting/search?dimension&#x3D;behavior. Meta: each dimension is its own flexible_spec entry (OR within, AND across). TikTok: video/creator interaction categories, sent as the ad group&#39;s actions. | [optional] |
| **work_positions** | [**Array&lt;CreateStandaloneAdRequestBehaviorsInner&gt;**](CreateStandaloneAdRequestBehaviorsInner.md) |  | [optional] |
| **work_employers** | [**Array&lt;CreateStandaloneAdRequestBehaviorsInner&gt;**](CreateStandaloneAdRequestBehaviorsInner.md) |  | [optional] |
| **work_industries** | [**Array&lt;CreateStandaloneAdRequestBehaviorsInner&gt;**](CreateStandaloneAdRequestBehaviorsInner.md) |  | [optional] |
| **income_tier** | **String** | Normalized household-income tier, same as POST /v1/ads/create. Incompatible with housing, employment and credit specialAdCategories. | [optional] |
| **user_os** | **Array&lt;String&gt;** | Meta &#x60;user_os&#x60;, e.g. [\&quot;iOS_ver_14.0_and_above\&quot;]. | [optional] |
| **user_device** | **Array&lt;String&gt;** | Meta &#x60;user_device&#x60;. | [optional] |
| **audience_include** | **Array&lt;String&gt;** | Custom or lookalike audience ids to include. | [optional] |
| **audience_exclude** | **Array&lt;String&gt;** | Custom or lookalike audience ids to exclude. | [optional] |
| **saved_targeting_id** | **String** | ID of a saved_targeting audience (POST /v1/ads/audiences), expanded as the base targeting. Precedence: savedTargetingId, then &#x60;targeting&#x60;, then the flat fields. | [optional] |
| **targeting** | [**TargetingSpec**](TargetingSpec.md) | Nested targeting object, same contract as POST /v1/ads/create and boost. Flat fields win per key. | [optional] |
| **raw_targeting** | **Hash&lt;String, Object&gt;** | Meta targeting spec sent as the BASE layer of the ad set&#39;s &#x60;targeting&#x60;, exactly as POST /v1/ads/create does. Use it for anything the flat fields cannot express, such as a layered &#x60;flexible_spec&#x60; (entries AND together, ids inside one entry OR).  Flat fields you also send are layered on top and win per key.  With rawTargeting present the US geo default is not injected. Meta requires &#x60;targeting_automation.advantage_audience&#x60; on create: when neither rawTargeting nor &#x60;advantageAudience&#x60; sets it, Zernio sends &#x60;advantage_audience: 0&#x60; (off).  | [optional] |
| **meta_saved_audience_id** | **String** | The id of a Meta saved audience on &#x60;adAccountId&#x60; (made in Ads Manager, listed by &#x60;GET /v1/ads/saved-audiences&#x60;). Its targeting is read live from Meta and used as &#x60;rawTargeting&#x60; for the new ad set, so flat targeting fields merge on top of it exactly as they do on &#x60;rawTargeting&#x60;.  Returns 404 when the id is not on the ad account, 400 &#x60;mutually_exclusive_fields&#x60; with &#x60;rawTargeting&#x60; or &#x60;savedTargetingId&#x60;, and 400 with &#x60;adSetId&#x60; (an existing ad set keeps its targeting). When the saved audience does not set &#x60;targeting_automation.advantage_audience&#x60;, Zernio sends 0 (off); send &#x60;advantageAudience&#x60; to turn it on.  | [optional] |
| **special_ad_categories** | **Array&lt;String&gt;** | Meta special ad categories on the new campaign. | [optional] |
| **special_ad_category_country** | **Array&lt;String&gt;** | Countries the special ad category applies to. Requires specialAdCategories. | [optional] |
| **advantage_audience** | [**CtwaAdRequestBodyAdvantageAudience**](CtwaAdRequestBodyAdvantageAudience.md) |  | [optional] |
| **objective** | **String** | Defaults to &#x60;OUTCOME_ENGAGEMENT&#x60; on POST /v1/ads/ctwa and POST /v1/ads/messaging, and to &#x60;OUTCOME_LEADS&#x60; on POST /v1/ads/call and on POST /v1/ads/messaging with &#x60;optimizationGoal: LEAD_GENERATION&#x60; (which accepts only &#x60;OUTCOME_LEADS&#x60;). &#x60;OUTCOME_SALES&#x60; and &#x60;OUTCOME_LEADS&#x60; require additional account configuration (Dataset linked to the WABA for sales) and may be rejected by Meta if missing.  | [optional] |
| **status** | **String** | Defaults to &#x60;ACTIVE&#x60;. &#x60;PAUSED&#x60; pauses only the top-most object this call creates: the new campaign (ad set and ads switched on), or, with &#x60;adSetId&#x60;, the new ads themselves.  | [optional] |
| **campaign_status** | **String** | Campaign-level status, same semantics as &#x60;POST /v1/ads/create&#x60;. Defaults to &#x60;status&#x60;.  - &#x60;PAUSED&#x60;: holds the new campaign off while the ad set and ads switch on (one resume call brings the whole hierarchy live). - &#x60;ACTIVE&#x60; with &#x60;status: PAUSED&#x60;: switches the campaign on and pauses the new ad set instead.  Only meaningful when a new campaign is created. Rejected with a 400 alongside &#x60;adSetId&#x60; (the attach shape reuses an existing campaign).  | [optional] |
| **ad_set_status** | **String** | Ad-set-level status, same semantics as &#x60;POST /v1/ads/create&#x60;. Sets the new ad set&#39;s switch alone and overrides &#x60;status&#x60; for it.  A level status (&#x60;campaignStatus&#x60;, &#x60;adSetStatus&#x60;, &#x60;adStatus&#x60;) always wins for its level, and &#x60;status: PAUSED&#x60; adds a hold of its own only when none of them is PAUSED.  Rejected with a 400 alongside &#x60;adSetId&#x60; (that ad set already exists).  | [optional] |
| **ad_status** | [**AdActivationStatus**](AdActivationStatus.md) | Ad-level status, same semantics as &#x60;POST /v1/ads/create&#x60;. Sets the new ads&#39; switch and overrides &#x60;status&#x60; for them, also with &#x60;adSetId&#x60;. Send &#x60;campaignStatus&#x60;, &#x60;adSetStatus&#x60; and &#x60;adStatus&#x60; all PAUSED to create every object paused.  | [optional] |
| **bid_strategy** | **String** | Meta bid strategy applied to the shared ad set. Defaults to &#x60;LOWEST_COST_WITHOUT_CAP&#x60; (auto-bid) when omitted. &#x60;LOWEST_COST_WITH_BID_CAP&#x60; and &#x60;COST_CAP&#x60; require &#x60;bidAmount&#x60;. &#x60;LOWEST_COST_WITH_MIN_ROAS&#x60; requires &#x60;roasAverageFloor&#x60;. The ad set &#x60;optimization_goal&#x60; comes from the endpoint (&#x60;CONVERSATIONS&#x60; on POST /v1/ads/ctwa, &#x60;QUALITY_CALL&#x60; on POST /v1/ads/call, the &#x60;optimizationGoal&#x60; field on POST /v1/ads/messaging); the bid strategy is independent.  | [optional] |
| **bid_amount** | **Float** | Whole currency units (e.g. &#x60;5&#x60; &#x3D; $5.00 on a USD account). Required when &#x60;bidStrategy&#x60; is &#x60;LOWEST_COST_WITH_BID_CAP&#x60; or &#x60;COST_CAP&#x60;; rejected otherwise.  | [optional] |
| **roas_average_floor** | **Float** | Decimal ROAS multiplier (e.g. &#x60;2.0&#x60; &#x3D; 2.0× ROAS floor). Required when &#x60;bidStrategy&#x60; is &#x60;LOWEST_COST_WITH_MIN_ROAS&#x60;; rejected otherwise. Meta enforces its own upper bound server-side.  | [optional] |
| **dsa_beneficiary** | **String** | Legal entity that benefits from the ad. Required when targeting EU users (EU DSA, Article 26). Optional if the ad account has a default beneficiary: set it once via &#x60;PATCH /v1/ads/accounts&#x60; or in Meta Ads Manager, and Meta fills it in whenever the field is omitted.  | [optional] |
| **dsa_payor** | **String** | Legal entity that pays for the ad. Can differ from &#x60;dsaBeneficiary&#x60; (for example, an agency paying for a client&#39;s ads). Same rules as &#x60;dsaBeneficiary&#x60;: required for EU targeting unless the ad account has a default payor.  | [optional] |
| **regional_regulated_categories** | **Array&lt;String&gt;** | Meta only. Regional regulation categories required when the ad set targets certain countries (e.g. AUSTRALIA_FINSERV, AUSTRALIA_UNIVERSAL, BRAZIL_REGULATION, INDIA_FINSERV, MALAYSIA_UNIVERSAL, SINGAPORE_UNIVERSAL, TAIWAN_FINSERV, TAIWAN_UNIVERSAL, THAILAND_UNIVERSAL, US_SECURITIES_LICENSING). Forwarded to the ad set. | [optional] |
| **regional_regulation_identities** | [**Hash&lt;String, UpdateAdSetRequestRegionalRegulationIdentitiesValue&gt;**](UpdateAdSetRequestRegionalRegulationIdentitiesValue.md) | Meta only. Verified identity IDs of the beneficiary and payer for each declared regionalRegulatedCategories value. Ignored when adSetId adds the ad to an existing ad set.  Meta may require them on API-created ad sets even when a default beneficiary and payer are set in Ads Manager (seen on AUSTRALIA_FINSERV), so sending them explicitly is the reliable path.  **Value:** the Verified identity ID (Meta Business Settings &gt; Verified identities), not a Page or Business ID. Beneficiary and payer may be the same ID. The IDs reach Meta unchanged.  Send each ID as a string of digits: IDs can have 17 digits, more than a JSON number holds exactly, and a rounded number is rejected. Numbers up to 9007199254740991 are still accepted.  **Keys by category:**  - AUSTRALIA_FINSERV: australia_finserv_beneficiary / australia_finserv_payer - TAIWAN_FINSERV: taiwan_finserv_beneficiary / taiwan_finserv_payer - INDIA_FINSERV: india_finserv_beneficiary / india_finserv_payer - TAIWAN_UNIVERSAL: taiwan_universal_beneficiary / taiwan_universal_payer - SINGAPORE_UNIVERSAL: singapore_universal_beneficiary / singapore_universal_payer - AUSTRALIA_UNIVERSAL, BRAZIL_REGULATION, MALAYSIA_UNIVERSAL, THAILAND_UNIVERSAL and US_SECURITIES_LICENSING: universal_beneficiary / universal_payer  When Meta rejects the ad set for a missing verified advertiser, the error carries param regionalRegulationIdentities, details.expectedIdentityKeys (keys the declared categories expect), details.suggestedCategories (markets Meta ties to that subcode) and Meta&#39;s metaCode, metaSubcode and fbtraceId.  | [optional] |
| **destination** | **String** | Where the conversation opens when the ad is tapped. Set this OR &#x60;destinations&#x60;, not both. | [optional] |
| **destinations** | **Array&lt;String&gt;** | Two or three messaging apps on ONE ad set, like Ads Manager&#39;s \&quot;all messaging apps\&quot;. Set this OR &#x60;destination&#x60;, not both.  The ad set gets Meta&#39;s combined destination_type (e.g. MESSAGING_INSTAGRAM_DIRECT_MESSENGER_WHATSAPP) and the creative one CTA per app, so Meta opens the app each viewer is likeliest to answer from.  - WhatsApp in the list still needs the Page paired with a WhatsApp Business number. - With &#x60;adSetId&#x60;, the existing ad set must already use that combined destination_type.  | [optional] |
| **preset** | **String** | Applies the Click-to-WhatsApp preset: &#x60;destination: whatsapp&#x60;, &#x60;CONVERSATIONS&#x60; optimization, the WhatsApp number linked to the Page (GET /v1/ads/presets shows which) and a default &#x60;welcomeMessage&#x60;. Fields you send win over the defaults.  - A 400 with another &#x60;destination&#x60;, with &#x60;destinations&#x60;, with &#x60;optimizationGoal: LEAD_GENERATION&#x60; or with &#x60;adSetId&#x60;.  | [optional] |
| **optimization_goal** | **String** | What the ad set optimizes for. Defaults to &#x60;CONVERSATIONS&#x60;. Cannot be combined with &#x60;adSetId&#x60; (the existing ad set owns its goal).  - &#x60;LEAD_GENERATION&#x60; needs a single &#x60;destination: whatsapp&#x60; (a 400 with &#x60;destinations&#x60; or another destination) and runs the campaign under &#x60;OUTCOME_LEADS&#x60;. - &#x60;objective&#x60;, when sent with &#x60;LEAD_GENERATION&#x60;, must be &#x60;OUTCOME_LEADS&#x60;. - With &#x60;existingCampaignId&#x60; the campaign must be &#x60;OUTCOME_LEADS&#x60; (a 400 otherwise). - Meta enables &#x60;LEAD_GENERATION&#x60; for WhatsApp per ad account and has no API to check it in advance. - On an ad account without it, Meta refuses the ad set with subcode 2490408: a 400 &#x60;platform_api_error&#x60; with &#x60;param: optimizationGoal&#x60;. &#x60;validateOnly&#x60; reports it without creating anything. - Use &#x60;CONVERSATIONS&#x60; there (with &#x60;objective: OUTCOME_LEADS&#x60; for a Leads campaign).  | [optional] |
| **placement_assets** | [**MetaPlacementAssets**](MetaPlacementAssets.md) | A different image or video per placement on one messaging ad, e.g. a 4:5 image on Feed and a 9:16 image on Stories/Reels. Works on the single-creative shape and on attach (&#x60;adSetId&#x60;).  Replaces top-level &#x60;imageUrl&#x60; / &#x60;video&#x60; (sending either alongside is a 400). &#x60;headline&#x60; and &#x60;body&#x60; stay required as the default copy. The CTA, &#x60;welcomeMessage&#x60; and &#x60;whatsappPhoneNumber&#x60; apply to every placement.  Single &#x60;destination&#x60; only. Meta cannot combine per-placement media with &#x60;destinations&#x60;: it drops the placement rules from a multi-destination creative, or refuses more than one call to action per placement rule with error 1885878. So that combination is a 400.  Also a 400 with &#x60;creatives[]&#x60;, &#x60;platformPostId&#x60;, &#x60;existingPostId&#x60; or &#x60;objectStoryId&#x60;, and on POST /v1/ads/call.  | [optional] |
| **workflow_id** | **String** | A workflow in the ad account&#39;s profile, stored on the ad. 404 when no such workflow exists in the profile.  When someone clicks the ad, the workflow starts in the conversation the click opens (on the first message, a postback or a standalone referral carrying the ad id), ahead of keyword-matched workflows, if it is active on the receiving account.  | [optional] |
| **validate_only** | **Boolean** | Dry-runs the ad on Meta with execution_options validate_only, as ONE inline campaign + ad set + creative + ad (or creative + ad on the existing ad set with &#x60;adSetId&#x60;). Nothing is uploaded, created or stored; media is checked by URL.  - **Supported:** one creative with &#x60;imageUrl&#x60;, image &#x60;placementAssets&#x60;, &#x60;carouselCards&#x60; (image cards or existing &#x60;video.id&#x60; cards), an existing &#x60;video.id&#x60;, or an existing post. - **Returns 400:** several creatives, a new &#x60;video.url&#x60; and video &#x60;placementAssets&#x60; (they need uploads first).  Success returns 200 with per-node results; a Meta rejection returns the Meta error.  | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::CreateMessagingAdRequest.new(
  stage: null,
  retry_on_server_error: null,
  creative_features: {auto_promotion_tag&#x3D;OPT_IN},
  ai_disclosure: null,
  tracking: null,
  account_id: null,
  ad_account_id: null,
  name: null,
  campaign_name: null,
  ad_set_name: null,
  platform_post_id: null,
  existing_post_id: null,
  object_story_id: null,
  page_id: null,
  whatsapp_phone_number: null,
  headline: null,
  body: null,
  description: null,
  image_url: null,
  video: null,
  welcome_message: null,
  carousel_cards: null,
  optimize_card_order: null,
  creatives: null,
  ad_set_id: null,
  existing_campaign_id: null,
  budget_level: null,
  budget_amount: null,
  budget_type: null,
  currency: null,
  start_date: null,
  end_date: null,
  countries: null,
  cities: null,
  regions: null,
  zips: null,
  metros: null,
  country_groups: null,
  custom_locations: null,
  age_min: null,
  age_max: null,
  interests: null,
  audience_id: null,
  placements: null,
  gender: null,
  languages: null,
  places: null,
  neighborhoods: null,
  excluded_locations: null,
  behaviors: null,
  work_positions: null,
  work_employers: null,
  work_industries: null,
  income_tier: null,
  user_os: null,
  user_device: null,
  audience_include: null,
  audience_exclude: null,
  saved_targeting_id: null,
  targeting: null,
  raw_targeting: null,
  meta_saved_audience_id: null,
  special_ad_categories: null,
  special_ad_category_country: null,
  advantage_audience: null,
  objective: null,
  status: null,
  campaign_status: null,
  ad_set_status: null,
  ad_status: null,
  bid_strategy: null,
  bid_amount: null,
  roas_average_floor: null,
  dsa_beneficiary: null,
  dsa_payor: null,
  regional_regulated_categories: null,
  regional_regulation_identities: null,
  destination: null,
  destinations: null,
  preset: null,
  optimization_goal: null,
  placement_assets: null,
  workflow_id: null,
  validate_only: null
)
```

