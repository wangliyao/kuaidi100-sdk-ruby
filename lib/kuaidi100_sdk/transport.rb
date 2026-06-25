# frozen_string_literal: true

require "net/http"
require "securerandom"
require "uri"

module Kuaidi100Sdk
  class Transport
    DEFAULT_TIMEOUT = 5

    attr_reader :open_timeout, :read_timeout

    def initialize(open_timeout: DEFAULT_TIMEOUT, read_timeout: DEFAULT_TIMEOUT)
      @open_timeout = open_timeout
      @read_timeout = read_timeout
    end

    def post_form(url, params)
      uri = URI.parse(url)
      request = Net::HTTP::Post.new(uri)
      request.set_form_data(stringify_keys(params))
      execute(uri, request)
    end

    def post_file(url, file:)
      uri = URI.parse(url)
      boundary = "----Kuaidi100Sdk#{SecureRandom.hex(12)}"
      request = Net::HTTP::Post.new(uri)
      request["Content-Type"] = "multipart/form-data; boundary=#{boundary}"
      request.body = multipart_body(boundary, file)
      execute(uri, request)
    end

    private

    def execute(uri, request)
      response = Net::HTTP.start(
        uri.hostname,
        uri.port,
        use_ssl: uri.scheme == "https",
        open_timeout: open_timeout,
        read_timeout: read_timeout
      ) do |http|
        http.request(request)
      end

      HttpResult.new(status: response.code, body: response.body)
    end

    def stringify_keys(params)
      params.each_with_object({}) do |(key, value), memo|
        memo[key.to_s] = value
      end
    end

    def multipart_body(boundary, file)
      filename = File.basename(file.path)
      [
        "--#{boundary}\r\n",
        "Content-Disposition: form-data; name=\"file\"; filename=\"#{filename}\"\r\n",
        "Content-Type: application/octet-stream\r\n\r\n",
        file.read,
        "\r\n--#{boundary}--\r\n"
      ].join
    ensure
      file.rewind if file.respond_to?(:rewind)
    end
  end
end
