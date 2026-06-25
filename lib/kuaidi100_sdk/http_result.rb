# frozen_string_literal: true

require "json"

module Kuaidi100Sdk
  class HttpResult
    attr_reader :status, :body

    def initialize(status:, body:)
      @status = status.to_i
      @body = body.to_s
    end

    def json
      return nil if body.strip.empty?

      @json ||= JSON.parse(body)
    end
  end
end
