# frozen_string_literal: true

require "test_helper"

class ApiTest < Minitest::Test
  class FakeTransport
    attr_reader :calls

    def initialize
      @calls = []
    end

    def post_form(url, params)
      @calls << [:post_form, url, params]
      Kuaidi100Sdk::HttpResult.new(status: 200, body: "{}")
    end

    def post_file(url, file:)
      @calls << [:post_file, url, file]
      Kuaidi100Sdk::HttpResult.new(status: 200, body: "{}")
    end
  end

  def test_query_track_posts_to_query_url
    transport = FakeTransport.new

    Kuaidi100Sdk::Api::QueryTrack.new(transport: transport).execute(param: "{}", customer: "c", sign: "s")

    assert_equal Kuaidi100Sdk::Api::Constants::QUERY_URL, transport.calls.first[1]
  end

  def test_auto_num_formats_url_with_num_and_key
    transport = FakeTransport.new

    Kuaidi100Sdk::Api::AutoNum.new(transport: transport).execute(num: "YT1", key: "k")

    assert_equal "http://www.kuaidi100.com/autonumber/auto?num=YT1&key=k", transport.calls.first[1]
  end

  def test_cloud_print_attachment_uses_file_upload
    transport = FakeTransport.new
    file = StringIO.new("image")
    file.define_singleton_method(:path) { "label.png" }

    Kuaidi100Sdk::Api::CloudPrintAttachment.new(transport: transport).execute(file: file, param: "{}", t: "1", key: "k", sign: "s")

    assert_equal :post_file, transport.calls.first[0]
  end

  def test_all_java_api_classes_exist
    expected = %i[
      AddressResolution AutoNum BOrder BOrderOfficial BsameCityExpress CloudPrintAttachment
      CloudPrintCommand CloudPrintCustom CloudPrintOld CloudPrintParcelsBill COrder ElecDetocr
      ExpressReachable IntAddressResolution InternationalShipment LabelCancel LabelV2 PickupCode
      PriceQuery PrintCloud PrintHtml PrintImg QueryTrack QueryTrackMap SameCityOrder SendSms
      Subscribe SubscribeWithMap ThirdAuth ThirdPlatformOrderCommitTask ThirdPlatformOrderUploadNum
      ThirdPlatformRest ThirdPlatformStoreAuth
    ]

    expected.each do |name|
      assert Kuaidi100Sdk::Api.const_defined?(name), "#{name} missing"
    end
  end
end
