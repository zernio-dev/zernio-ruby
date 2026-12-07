module ZernioV2
  module Operations
    Operation = ::Struct.new(:http_method, :path, :idempotency_required, :cursor, :pattern, :path_parameter_count, keyword_init: true)

    TABLE_FILE = ::File.expand_path('../../zernio_v2/operations.json', __dir__)

    def self.all
      @all ||= ::JSON.parse(::File.read(TABLE_FILE))
        .map { |row| build(row) }
        .each_with_index
        .sort_by { |operation, index| [operation.path_parameter_count, index] }
        .map(&:first)
        .freeze
    end

    def self.find(method:, path:)
      verb = method.to_s.upcase
      all.find { |operation| operation.http_method == verb && operation.pattern.match?(path) }
    end

    def self.build(row)
      Operation.new(
        http_method: row['method'],
        path: row['path'],
        idempotency_required: row['idempotencyRequired'] == true,
        cursor: row['cursor'],
        pattern: pattern_of(row['path']),
        path_parameter_count: row['path'].scan(/\{[^}]+\}/).length
      ).freeze
    end

    def self.pattern_of(template)
      segments = template.split(/(\{[^}]+\})/).map do |segment|
        segment.start_with?('{') ? '[^/]+' : ::Regexp.escape(segment)
      end
      ::Regexp.new("\\A#{segments.join}\\z")
    end

    private_class_method :build, :pattern_of
  end
end
