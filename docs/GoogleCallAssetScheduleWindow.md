# Zernio::GoogleCallAssetScheduleWindow

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **day_of_week** | **String** |  |  |
| **start_hour** | **Integer** |  |  |
| **start_minute** | **Integer** |  | [optional][default to START_MINUTE::N0] |
| **end_hour** | **Integer** | 24 means midnight at the end of the day, and then endMinute must be 0. |  |
| **end_minute** | **Integer** |  | [optional][default to END_MINUTE::N0] |

## Example

```ruby
require 'zernio-sdk'

instance = Zernio::GoogleCallAssetScheduleWindow.new(
  day_of_week: null,
  start_hour: null,
  start_minute: null,
  end_hour: null,
  end_minute: null
)
```

