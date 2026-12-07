module ZernioV2
  class ZernioV2Error < ::StandardError
    attr_reader :status, :code, :type, :param, :issues, :accepted, :details, :request_id, :doc_url, :response_body

    def initialize(fields)
      super(fields[:message])
      @status = fields[:status]
      @code = fields[:code]
      @type = fields[:type]
      @retryable = fields[:retryable] == true
      @param = fields[:param]
      @issues = fields[:issues] || []
      @accepted = fields[:accepted]
      @details = fields[:details]
      @request_id = fields[:request_id]
      @doc_url = fields[:doc_url]
      @response_body = fields[:response_body]
    end

    def retryable
      @retryable
    end

    alias retryable? retryable

    def self.from_api_error(api_error, replay_safe:)
      return connection_error(api_error, replay_safe: replay_safe) if api_error.code.to_i.zero?

      from_response(status: api_error.code.to_i, headers: api_error.response_headers, body: api_error.response_body)
    end

    def self.from_response(status:, headers:, body:)
      parsed = parse_json(body)
      raw_error = parsed['error'] if parsed.is_a?(::Hash)
      request_id = header_value(headers, 'x-request-id')
      return unrecognised_response(status: status, raw_error: raw_error, request_id: request_id, body: body) unless raw_error.is_a?(::Hash) && raw_error['code'].is_a?(::String)

      new(
        status: status,
        code: raw_error['code'],
        type: raw_error['type'] || 'api_error',
        message: raw_error['message'] || "HTTP #{status}",
        retryable: raw_error['retryable'] == true,
        param: raw_error['param'],
        issues: raw_error['issues'],
        accepted: raw_error['accepted'],
        details: raw_error['details'],
        request_id: raw_error['requestId'] || request_id,
        doc_url: raw_error['docUrl'],
        response_body: body
      )
    end

    def self.unrecognised_response(status:, raw_error:, request_id:, body:)
      new(
        status: status,
        code: "http_#{status}",
        type: 'api_error',
        message: unrecognised_message(raw_error) || "HTTP #{status}",
        retryable: false,
        request_id: request_id,
        response_body: body
      )
    end

    def self.unrecognised_message(raw_error)
      message = raw_error.is_a?(::Hash) ? raw_error['message'] : raw_error
      message if message.is_a?(::String) && !message.empty?
    end

    def self.connection_error(api_error, replay_safe:)
      reason = api_error.message.to_s.lines.first.to_s.chomp
      timed_out = reason.downcase.include?('timed out')
      new(
        status: 0,
        code: timed_out ? 'timeout' : 'network_error',
        type: 'connection_error',
        message: timed_out ? 'The request timed out before the API answered' : "The API could not be reached: #{reason}",
        retryable: replay_safe
      )
    end

    def self.parse_json(body)
      return body if body.is_a?(::Hash)

      ::JSON.parse(body.to_s)
    rescue ::JSON::ParserError
      nil
    end

    def self.header_value(headers, name)
      return nil if headers.nil?

      headers.each do |key, value|
        return Array(value).first if key.to_s.casecmp?(name)
      end
      nil
    end

    private_class_method :unrecognised_response, :unrecognised_message, :connection_error, :parse_json, :header_value
  end
end
