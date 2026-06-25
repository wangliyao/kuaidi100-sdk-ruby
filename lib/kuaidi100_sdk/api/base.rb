# frozen_string_literal: true

module Kuaidi100Sdk
  module Api
    class Base
      attr_reader :transport

      def initialize(transport: Transport.new)
        @transport = transport
      end

      def execute(params = {})
        transport.post_form(api_url(params), params)
      end

      def api_url(_params = {})
        self.class::URL
      end
    end
  end
end
