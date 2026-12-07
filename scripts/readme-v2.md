## API v2

The gem also ships a client for API v2 (`https://api.zernio.com/v2`) as `Zernio::V2` (same as `ZernioV2`). It uses the same API key as v1, and v1 keeps working unchanged.

### Install

```bash
gem install zernio-sdk
```

`require 'zernio-sdk'` loads both clients; `require 'zernio/v2'` loads only v2.

### Create the client

```ruby
require 'zernio/v2'

zernio = Zernio::V2::Client.new(api_key: ENV.fetch('ZERNIO_API_KEY'))
```

It sends `Authorization: Bearer <key>`, a 60 second timeout and the user agent `zernio-ruby/<version> (v2)`. Pass `base_url:` or `timeout:` (seconds) to change them. Every v2 API class has an accessor: `zernio.accounts`, `zernio.posts`, `zernio.profiles`, `zernio.whats_app`, ...

### List with a cursor

```ruby
page = zernio.accounts.list_accounts(limit: 50)
page.data.each { |account| puts account.id }
next_page = zernio.accounts.list_accounts(limit: 50, cursor: page.pagination.next_cursor) if page.pagination.has_more

zernio.each_item { |cursor| zernio.accounts.list_accounts(limit: 100, cursor: cursor) }.each do |account|
  puts account.id
end
```

`each_item` returns a lazy `Enumerator` that follows `pagination.nextCursor` while `hasMore` is true.

### Writes and idempotency keys

```ruby
profile = zernio.profiles.create_profile({ name: 'Acme' })
```

Operations that require an `Idempotency-Key` get a new UUID v4 key on every call, so calling again after a timeout can repeat the write. To retry a write safely, pass your own key and reuse it on the retry:

```ruby
zernio.profiles.create_profile({ name: 'Acme' }, idempotency_key: 'acme-profile-1')
```

### Errors

Every non-2xx answer raises `Zernio::V2::ZernioV2Error`, parsed from the v2 error envelope:

```ruby
begin
  zernio.profiles.get_profile('prof_missing')
rescue Zernio::V2::ZernioV2Error => e
  puts e.status
  puts e.code
  puts e.type
  puts e.message
  puts e.request_id
  retry_later if e.retryable?
end
```

It also carries `param`, `issues`, `accepted`, `details` and `doc_url`. A timeout or an unreachable host raises the same class with `status` 0, `type` `connection_error` and `code` `timeout` or `network_error`; `retryable?` is true for it only on a GET or on a write that carries your own `idempotency_key`. Arguments outside the spec's limits (for example `limit: 500`) raise `ArgumentError` before any request is sent.

