module ZernioV2
  class Client
    DEFAULT_BASE_URL = 'https://api.zernio.com/v2'.freeze
    DEFAULT_TIMEOUT_SECONDS = 60

    API_CLASSES = ZernioV2.constants.sort.each_with_object({}) do |name, classes|
      next unless name.to_s.end_with?('Api')

      api_class = ZernioV2.const_get(name)
      next unless api_class.is_a?(Class) && api_class.instance_method(:initialize).parameters == [[:opt, :api_client]]

      accessor = name.to_s.delete_suffix('Api').gsub(/([A-Z]+)([A-Z][a-z])/, '\1_\2').gsub(/([a-z\d])([A-Z])/, '\1_\2').downcase
      classes[accessor.to_sym] = api_class
    end.freeze

    attr_reader :api_client

    def initialize(api_key:, base_url: DEFAULT_BASE_URL, timeout: DEFAULT_TIMEOUT_SECONDS)
      @api_client = RequestClient.new(configuration_for(api_key: api_key, base_url: base_url, timeout: timeout))
      @api_client.user_agent = self.class.user_agent
      @apis = {}
    end

    def self.user_agent
      "zernio-ruby/#{Zernio::VERSION} (v2)"
    end

    def api(api_class)
      @apis[api_class] ||= api_class.new(@api_client)
    end

    API_CLASSES.each do |accessor, api_class|
      define_method(accessor) { api(api_class) }
    end

    def each_item(&fetch_page)
      Pagination.items(&fetch_page)
    end

    private

    def configuration_for(api_key:, base_url:, timeout:)
      uri = ::URI.parse(base_url)
      raise ::ArgumentError, "base_url must be an absolute http(s) URL, got #{base_url.inspect}" unless uri.is_a?(::URI::HTTP) && uri.host

      Configuration.new.tap do |config|
        config.scheme = uri.scheme
        config.host = uri.port == uri.default_port ? uri.host : "#{uri.host}:#{uri.port}"
        config.base_path = uri.path
        config.access_token = api_key
        config.timeout = timeout
      end
    end
  end
end
