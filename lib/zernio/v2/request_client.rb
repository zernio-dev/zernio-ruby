module ZernioV2
  class RequestClient < ApiClient
    IDEMPOTENCY_HEADER = 'Idempotency-Key'.freeze

    def call_api(http_method, path, opts = {})
      operation = Operations.find(method: http_method, path: path)
      headers = with_idempotency_key(headers: opts[:header_params] || {}, operation: operation)
      super(http_method, path, opts.merge(header_params: headers))
    rescue ApiError => e
      raise ZernioV2Error.from_api_error(e, replay_safe: replay_safe?(http_method: http_method, operation: operation))
    end

    private

    def with_idempotency_key(headers:, operation:)
      return headers unless operation&.idempotency_required
      return headers if headers.keys.any? { |key| key.to_s.casecmp?(IDEMPOTENCY_HEADER) }

      headers.merge(IDEMPOTENCY_HEADER => ::SecureRandom.uuid)
    end

    def replay_safe?(http_method:, operation:)
      http_method.to_s.casecmp?('GET') || operation&.idempotency_required == true
    end
  end
end
