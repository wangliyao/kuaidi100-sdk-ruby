# frozen_string_literal: true

require "test_helper"

class TransportTest < Minitest::Test
  def test_http_result_parses_json_body
    result = Kuaidi100Sdk::HttpResult.new(status: 200, body: "{\"ok\":true}")

    assert_equal({ "ok" => true }, result.json)
  end

  def test_http_result_returns_nil_json_for_blank_body
    result = Kuaidi100Sdk::HttpResult.new(status: 204, body: "")

    assert_nil result.json
  end
end
