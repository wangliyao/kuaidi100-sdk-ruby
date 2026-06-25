# frozen_string_literal: true

require "test_helper"

class ClientTest < Minitest::Test
  class FakeTransport
    attr_reader :calls

    def initialize
      @calls = []
    end

    def post_form(url, params)
      @calls << [url, params]
      Kuaidi100Sdk::HttpResult.new(status: 200, body: "{}")
    end

    def post_file(url, file:)
      @calls << [url, file]
      Kuaidi100Sdk::HttpResult.new(status: 200, body: "{}")
    end
  end

  def test_query_track_json_encodes_param_and_query_signs
    transport = FakeTransport.new
    client = Kuaidi100Sdk::Client.new(key: "key", customer: "customer", secret: "secret", transport: transport)

    client.query_track(com: "yuantong", num: "YT1", phone: "13800000000")

    _, params = transport.calls.first
    assert_equal "customer", params[:customer]
    assert_equal Kuaidi100Sdk::SignUtils.query_sign(params[:param], "key", "customer"), params[:sign]
    assert_equal({ "com" => "yuantong", "num" => "YT1", "phone" => "13800000000" }, JSON.parse(params[:param]))
  end

  def test_label_v2_order_sets_order_method_and_print_sign
    transport = FakeTransport.new
    client = Kuaidi100Sdk::Client.new(key: "key", customer: "customer", secret: "secret", transport: transport)

    client.label_v2_order(kuaidicom: "shunfeng", orderId: "order-1")

    _, params = transport.calls.first
    assert_equal Kuaidi100Sdk::Api::Constants::ORDER, params[:method]
    assert_equal Kuaidi100Sdk::SignUtils.print_sign(params[:param], params[:t], "key", "secret"), params[:sign]
  end

  def test_label_v2_repeat_print_uses_print_old_method
    transport = FakeTransport.new
    client = Kuaidi100Sdk::Client.new(key: "key", secret: "secret", transport: transport)

    client.label_v2_repeat_print(taskId: "task-1")

    _, params = transport.calls.first
    assert_equal Kuaidi100Sdk::Api::Constants::CLOUD_PRINT_OLD_METHOD, params[:method]
  end

  def test_pickup_code_register_sets_pickup_method
    transport = FakeTransport.new
    client = Kuaidi100Sdk::Client.new(key: "key", secret: "secret", transport: transport)

    client.pickup_code_register(kuaidicom: "shunfeng", logisticsNum: "SF1")

    url, params = transport.calls.first
    assert_equal Kuaidi100Sdk::Api::Constants::PICKUP_CODE_REGISTER_URL, url
    assert_equal Kuaidi100Sdk::Api::Constants::PICKUP_CODE_REGISTER_METHOD, params[:method]
  end
end
