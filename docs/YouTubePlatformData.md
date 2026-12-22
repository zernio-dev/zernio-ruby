# Zernio::YouTubePlatformData

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **title** | **String** | Video title. Defaults to first line of content or \&quot;Untitled Video\&quot;. Must be ≤ 100 characters. | [optional] |
| **visibility** | **String** | Video visibility: public (default, anyone can watch), unlisted (link only), private (invite only) | [optional][default to &#39;public&#39;] |
| **made_for_kids** | **Boolean** | COPPA compliance flag. Set true for child-directed content (restricts comments, notifications, ad targeting). Defaults to false. YouTube may block views if not explicitly set. | [optional][default to false] |
| **first_comment** | **String** | Optional first comment to post immediately after video upload. Up to 10,000 characters (YouTube&#39;s comment limit). | [optional] |
| **contains_synthetic_media** | **Boolean** | AI-generated content disclosure. Set true if the video contains synthetic content that could be mistaken for real. YouTube may add a label. | [optional][default to false] |
| **notify_subscribers** | **Boolean** | Set false to skip notifying subscribers about this upload (YouTube&#39;s notifySubscribers). Defaults to true. | [optional][default to true] |
| **category_id** | **String** | YouTube video category ID. Defaults to 22 (People &amp; Blogs). Common: 1 (Film), 2 (Autos), 10 (Music), 15 (Pets), 17 (Sports), 20 (Gaming), 23 (Comedy), 24 (Entertainment), 25 (News), 26 (Howto), 27 (Education), 28 (Science &amp; Tech). | [optional][default to &#39;22&#39;] |
| **playlist_id** | **String** | Optional YouTube playlist ID to add the video to after upload (e.g. &#39;PLxxxxxxxxxxxxx&#39;). Use GET /v1/accounts/{id}/youtube-playlists to list available playlists. Works for both immediate and scheduled uploads. Quota cost: 50 YouTube API units per call. | [optional] |
| **playlist_warning** | **String** | Set when the video published but the playlist add failed: while Zernio retries, then with the final reason if it gives up. Cleared once the video is added. | [optional][readonly] |
| **default_language** | **String** | Language of the title and description (BCP-47, e.g. ko). | [optional] |
| **default_audio_language** | **String** | Spoken language of the video (BCP-47, e.g. ko). When a video has no audio language, YouTube may set en-US once its metadata is updated. | [optional] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::YouTubePlatformData.new(
  title: null,
  visibility: null,
  made_for_kids: null,
  first_comment: null,
  contains_synthetic_media: null,
  notify_subscribers: null,
  category_id: null,
  playlist_id: null,
  playlist_warning: null,
  default_language: null,
  default_audio_language: null
)
```

