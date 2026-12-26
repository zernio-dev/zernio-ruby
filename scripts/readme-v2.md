## API v2

Set the `ZERNIO_API_KEY` environment variable to your API key. Both versions use the same key. The v2 client is available as `Zernio::V2` or `ZernioV2`.

`require 'zernio-sdk'` loads both clients. `require 'zernio/v2'` loads only v2.

### Create the client

```ruby
require 'zernio/v2'

zernio = Zernio::V2::Client.new(api_key: ENV.fetch('ZERNIO_API_KEY'))
```

The client defaults to `https://api.zernio.com/v2` with a 60-second timeout. Set `base_url:` or `timeout:` (in seconds) to override these defaults. Requests include `Authorization: Bearer <key>` and the user agent `zernio-ruby/<version> (v2)`.

Use `zernio.accounts`, `zernio.posts`, `zernio.profiles` or `zernio.whats_app` to access those APIs.

### List with a cursor

```ruby
page = zernio.accounts.list_accounts(limit: 50)
page.data.each { |account| puts account.id }
next_page = zernio.accounts.list_accounts(limit: 50, cursor: page.pagination.next_cursor) if page.pagination.has_more

# Alternatively, start from the first page and print every account ID.
zernio.each_item { |cursor| zernio.accounts.list_accounts(limit: 100, cursor: cursor) }.each do |account|
  puts account.id
end
```

`each_item` returns a lazy `Enumerator` that follows `pagination.nextCursor` while `hasMore` is true.

### Writes and idempotency keys

This creates a profile. Choose a name unique to your team and a new idempotency key for each profile. To retry the same request after a timeout, reuse both the key and the body.

```ruby
profile = zernio.profiles.create_profile({ name: 'Acme' }, idempotency_key: 'acme-profile-1')
```

If you omit `idempotency_key:`, the client generates a new UUID v4 for each call that requires an `Idempotency-Key` header. Repeating the call then counts as a new write.

### Errors

The client raises `Zernio::V2::ZernioV2Error` on an HTTP error. This example looks up a sample ID outside your workspace to show how to handle a 404.

```ruby
begin
  zernio.profiles.get_profile('000000000000000000000000')
rescue Zernio::V2::ZernioV2Error => e
  puts e.status
  puts e.code
  puts e.type
  puts e.message
  puts e.request_id
  puts 'Try again later' if e.retryable?
end
```

The error also exposes `param`, `issues`, `accepted`, `details` and `doc_url`. For a timeout or an unreachable host, the same class reports status `0`, type `connection_error` and code `timeout` or `network_error`. For these connection errors, `retryable?` is true on a GET or a write that requires an idempotency key and uses one you supplied.

The client rejects `zernio.accounts.list_accounts(limit: 500)` with `ArgumentError` before sending a request. The maximum is 100.

<a name="getting-started"></a>

## Getting started with API v1

Existing v1 code continues to work with `require 'zernio-sdk'`. See the [v1 setup and key creation example](docs/APIKeysApi.md#create_api_key) or browse the endpoints below.

<a name="documentation-for-api-endpoints"></a>
