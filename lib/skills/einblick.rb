# frozen_string_literal: true

# Reads retained OpenTelemetry application logs from Einblick.
module Skills
  # Queries Lean production Einblick using its versioned log API.
  class Einblick
    LIST_LOGS_URL = 'https://einblick.lean-thoughts.com/einblick.v1.Service/ListLogs'
    LOG_PAGE_SIZE = 20
    PROTOBUF_JSON = 'application/pbjson'

    # Returns nil when EINBLICK_API_TOKEN is unset or blank.
    def self.from_environment
      token = ENV.fetch('EINBLICK_API_TOKEN', '').strip
      new(token) unless token.empty?
    end

    def initialize(token, http_client: HTTPClient.new)
      @token = token
      @http_client = http_client
    end

    # Returns the latest page for the exact service and half-open time range.
    # Reports whether more logs remain and the effective start if retention clipped the range.
    def list_logs(service:, start_time:, end_time:)
      page = @http_client.post_json(
        LIST_LOGS_URL,
        { service: service, startTime: start_time, endTime: end_time, pageSize: LOG_PAGE_SIZE },
        headers: {
          'Accept' => PROTOBUF_JSON,
          'Content-Type' => PROTOBUF_JSON,
          'Authorization' => "Bearer #{@token}"
        }
      )
      { logs: page.fetch('logs', []), effective_start_time: page['effectiveStartTime'],
        more_logs: !page['nextPageToken'].to_s.empty? }.compact
    end
  end
end
