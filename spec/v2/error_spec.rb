require_relative 'support'

RSpec.describe ZernioV2::ZernioV2Error do
  envelope = {
    error: {
      code: 'unknown_field',
      type: 'invalid_request_error',
      message: 'Unknown query parameter bogus',
      param: 'bogus',
      issues: [{ path: 'bogus', code: 'unrecognized_keys', message: 'Unrecognized key' }],
      accepted: %w[limit cursor],
      requestId: 'req_body_1',
      retryable: false,
      docUrl: 'https://docs.zernio.com/errors/unknown_field'
    }
  }.to_json

  it 'raises a typed error parsed from the error envelope' do
    stub_v2(code: 400, body: envelope, headers: { 'x-request-id' => 'req_header_1' })

    expect { v2_client.accounts.list_accounts }.to raise_error(described_class) { |error|
      expect(error.status).to eq(400)
      expect(error.code).to eq('unknown_field')
      expect(error.type).to eq('invalid_request_error')
      expect(error.message).to eq('Unknown query parameter bogus')
      expect(error.param).to eq('bogus')
      expect(error.issues.first['code']).to eq('unrecognized_keys')
      expect(error.accepted).to eq(%w[limit cursor])
      expect(error.request_id).to eq('req_body_1')
      expect(error.retryable?).to be(false)
      expect(error.doc_url).to eq('https://docs.zernio.com/errors/unknown_field')
    }
  end

  it 'takes the request id from the x-request-id header when the body has none' do
    body = { error: { code: 'rate_limited', type: 'rate_limit_error', message: 'Slow down', retryable: true, details: { scope: 'minute' } } }.to_json
    stub_v2(code: 429, body: body, headers: { 'X-Request-Id' => 'req_header_2' })

    expect { v2_client.accounts.list_accounts }.to raise_error(described_class) { |error|
      expect(error.request_id).to eq('req_header_2')
      expect(error.retryable?).to be(true)
      expect(error.details).to eq('scope' => 'minute')
    }
  end

  it 'falls back to http_<status> when the body is not an error envelope' do
    stub_v2(code: 502, body: '<html>Bad gateway</html>', headers: { 'Content-Type' => 'text/html' })

    expect { v2_client.accounts.list_accounts }.to raise_error(described_class) { |error|
      expect(error.status).to eq(502)
      expect(error.code).to eq('http_502')
      expect(error.type).to eq('api_error')
      expect(error.retryable?).to be(false)
    }
  end

  it 'turns a timeout into a connection error' do
    api_error = ZernioV2::ApiError.new('Connection timed out')
    error = described_class.from_api_error(api_error, replay_safe: true)

    expect(error.status).to eq(0)
    expect(error.code).to eq('timeout')
    expect(error.type).to eq('connection_error')
    expect(error.retryable?).to be(true)
  end

  it 'turns an unreachable host into a network error' do
    api_error = ZernioV2::ApiError.new(code: 0, message: "Couldn't resolve host name")
    error = described_class.from_api_error(api_error, replay_safe: false)

    expect(error.code).to eq('network_error')
    expect(error.message).to eq("The API could not be reached: Couldn't resolve host name")
    expect(error.retryable?).to be(false)
  end
end
