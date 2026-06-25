# frozen_string_literal: true

require "digest"

module Kuaidi100Sdk
  module SignUtils
    module_function

    def sign(message)
      Digest::MD5.hexdigest(message.to_s).upcase
    end

    def query_sign(param, key, customer)
      sign("#{param}#{key}#{customer}")
    end

    def print_sign(param, timestamp, key, secret)
      sign("#{param}#{timestamp}#{key}#{secret}")
    end

    def cloud_sign(key, secret)
      sign("#{key}#{secret}")
    end

    def sms_sign(key, user_id)
      sign("#{key}#{user_id}")
    end
  end
end
