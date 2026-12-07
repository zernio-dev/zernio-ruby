require_relative 'support'

RSpec.describe ZernioV2::RequestClient do
  uuid_v4 = /\A\h{8}-\h{4}-4\h{3}-[89ab]\h{3}-\h{12}\z/

  it 'adds one uuid v4 Idempotency-Key to an operation that requires it' do
    requests = stub_v2(code: 201)
    v2_client.profiles.create_profile({ name: 'Acme' })

    keys = requests.first.options[:headers].keys.select { |key| key.to_s.casecmp?('Idempotency-Key') }
    expect(keys.length).to eq(1)
    expect(header_of(requests.first, 'Idempotency-Key')).to match(uuid_v4)
  end

  it 'generates a new key for each call' do
    requests = stub_v2(code: 201)
    client = v2_client
    client.profiles.create_profile({ name: 'Acme' })
    client.profiles.create_profile({ name: 'Acme' })

    expect(header_of(requests[0], 'Idempotency-Key')).not_to eq(header_of(requests[1], 'Idempotency-Key'))
  end

  it 'keeps the key the caller passed' do
    requests = stub_v2(code: 201)
    v2_client.profiles.create_profile({ name: 'Acme' }, idempotency_key: 'caller-key-1')

    keys = requests.first.options[:headers].keys.select { |key| key.to_s.casecmp?('Idempotency-Key') }
    expect(keys.length).to eq(1)
    expect(header_of(requests.first, 'Idempotency-Key')).to eq('caller-key-1')
  end

  it 'adds a key to a path with parameters when the operation requires it' do
    requests = stub_v2(code: 204)
    v2_client.profiles.delete_profile('prof_123')

    expect(header_of(requests.first, 'Idempotency-Key')).to match(uuid_v4)
  end

  it 'marks a timed out write with a generated key as not retryable' do
    Typhoeus.stub(/api\.example\.test/).and_return(Typhoeus::Response.new(code: 0, return_code: :operation_timedout))

    expect { v2_client.profiles.create_profile({ name: 'Acme' }) }.to raise_error(ZernioV2::ZernioV2Error) { |error|
      expect(error.code).to eq('timeout')
      expect(error.retryable?).to be(false)
    }
  end

  it 'marks a timed out write with the caller key as retryable' do
    Typhoeus.stub(/api\.example\.test/).and_return(Typhoeus::Response.new(code: 0, return_code: :operation_timedout))

    expect { v2_client.profiles.create_profile({ name: 'Acme' }, idempotency_key: 'caller-key-1') }.to raise_error(ZernioV2::ZernioV2Error) { |error|
      expect(error.retryable?).to be(true)
    }
  end

  it 'adds no key to an operation that does not require it' do
    requests = stub_v2
    v2_client.profiles.list_profiles

    expect(header_of(requests.first, 'Idempotency-Key')).to be_nil
  end
end

RSpec.describe ZernioV2::Operations do
  it 'prefers a literal path over a path parameter' do
    operation = described_class.find(method: :POST, path: '/profiles')

    expect(operation.path).to eq('/profiles')
    expect(operation.idempotency_required).to be(true)
  end

  it 'matches a path template with its parameter filled in' do
    operation = described_class.find(method: :GET, path: '/profiles/prof_123')

    expect(operation.path).to eq('/profiles/{profileId}')
  end

  it 'records where list operations take their cursor' do
    expect(described_class.find(method: :GET, path: '/accounts').cursor).to eq('query')
  end
end
