module ZernioV2
  class RequestClient < ApiClient
    IDEMPOTENCY_HEADER = 'Idempotency-Key'.freeze

    def call_api(http_method, path, opts = {})
      operation = Operations.find(method: http_method, path: path)
      caller_headers = opts[:header_params] || {}
      headers = with_idempotency_key(headers: caller_headers, operation: operation)
      super(http_method, path, opts.merge(header_params: headers))
    rescue ApiError => e
      raise ZernioV2Error.from_api_error(e, replay_safe: replay_safe?(http_method: http_method, operation: operation, caller_headers: caller_headers || {}))
    end

    private

    def with_idempotency_key(headers:, operation:)
      return headers unless operation&.idempotency_required
      return headers if idempotency_key?(headers)

      headers.merge(IDEMPOTENCY_HEADER => ::SecureRandom.uuid)
    end

    def replay_safe?(http_method:, operation:, caller_headers:)
      return true if http_method.to_s.casecmp?('GET')

      operation&.idempotency_required == true && idempotency_key?(caller_headers)
    end

    def idempotency_key?(headers)
      headers.keys.any? { |key| key.to_s.casecmp?(IDEMPOTENCY_HEADER) }
    end
  end
end
