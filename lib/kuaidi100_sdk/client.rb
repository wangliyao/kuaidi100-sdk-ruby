# frozen_string_literal: true

require "json"

module Kuaidi100Sdk
  class Client
    attr_reader :key, :customer, :secret, :user_id, :transport

    def initialize(key:, secret: nil, customer: nil, user_id: nil, transport: Transport.new)
      @key = key
      @secret = secret
      @customer = customer
      @user_id = user_id
      @transport = transport
    end

    def execute(api_class, params = {})
      api_class.new(transport: transport).execute(params)
    end

    def query_track(**payload)
      execute(Api::QueryTrack, query_request(payload))
    end

    def query_track_map(**payload)
      execute(Api::QueryTrackMap, query_request(payload))
    end

    def subscribe(**payload)
      execute(Api::Subscribe, subscribe_request(payload))
    end

    def subscribe_with_map(**payload)
      execute(Api::SubscribeWithMap, subscribe_request(payload))
    end

    def auto_num(num:)
      execute(Api::AutoNum, num: num, key: key)
    end

    def address_resolution(**payload)
      execute(Api::AddressResolution, print_request(nil, payload))
    end

    def international_address_resolution(**payload)
      execute(Api::IntAddressResolution, print_request(nil, payload))
    end

    def label_v2_order(**payload)
      execute(Api::LabelV2, print_request(Api::Constants::ORDER, payload))
    end

    def label_v2_repeat_print(**payload)
      execute(Api::LabelV2, print_request(Api::Constants::CLOUD_PRINT_OLD_METHOD, payload))
    end

    def label_v2_custom(**payload)
      execute(Api::LabelV2, print_request(Api::Constants::CUSTOM, payload))
    end

    def label_v2_delivery_time(**payload)
      execute(Api::LabelV2, print_request(Api::Constants::TIME, payload))
    end

    def label_v2_back_order(**payload)
      execute(Api::LabelV2, print_request(Api::Constants::BACKORDER, payload))
    end

    def label_v2_intercept_order(**payload)
      execute(Api::LabelV2, print_request(Api::Constants::INTERCEPTORDER, payload))
    end

    def label_cancel(**payload)
      execute(Api::LabelCancel, print_request(Api::Constants::CANCEL_METHOD, payload))
    end

    def print_img(**payload)
      execute(Api::PrintImg, print_request(Api::Constants::ELECTRONIC_ORDER_PIC_METHOD, payload))
    end

    def print_html(**payload)
      execute(Api::PrintHtml, print_request(Api::Constants::ELECTRONIC_ORDER_HTML_METHOD, payload))
    end

    def print_cloud(**payload)
      execute(Api::PrintCloud, print_request(Api::Constants::ELECTRONIC_ORDER_PRINT_METHOD, payload))
    end

    def cloud_print_command(**payload)
      execute(Api::CloudPrintCommand, print_request(Api::Constants::CLOUD_PRINT_COMMAND, payload))
    end

    def cloud_print_old(**payload)
      execute(Api::CloudPrintOld, print_request(Api::Constants::CLOUD_PRINT_OLD_METHOD, payload))
    end

    def cloud_print_custom(**payload)
      execute(Api::CloudPrintCustom, print_request(Api::Constants::CLOUD_PRINT_CUSTOM_METHOD, payload))
    end

    def cloud_print_attachment(file:, **payload)
      execute(Api::CloudPrintAttachment, print_request(Api::Constants::CLOUD_PRINT_ATTACHMENT_METHOD, payload).merge(file: file))
    end

    def cloud_print_parcels_bill(**payload)
      execute(Api::CloudPrintParcelsBill, print_request(Api::Constants::BILL_PARCELS_METHOD, payload))
    end

    def border_transport_capacity(**payload)
      execute(Api::BOrder, print_request(Api::Constants::B_ORDER_QUERY_TRANSPORT_CAPACITY_METHOD, payload))
    end

    def border_order(**payload)
      execute(Api::BOrder, print_request(Api::Constants::B_ORDER_SEND_METHOD, payload))
    end

    def border_get_code(**payload)
      execute(Api::BOrder, print_request(Api::Constants::B_ORDER_CODE_METHOD, payload))
    end

    def border_cancel(**payload)
      execute(Api::BOrder, print_request(Api::Constants::B_ORDER_CANCEL_METHOD, payload))
    end

    def border_official_order(**payload)
      execute(Api::BOrderOfficial, print_request(Api::Constants::B_ORDER_OFFICIAL_ORDER_METHOD, payload))
    end

    def border_official_cancel(**payload)
      execute(Api::BOrderOfficial, print_request(Api::Constants::B_ORDER_OFFICIAL_CANCEL_METHOD, payload))
    end

    def border_official_price(**payload)
      execute(Api::BOrderOfficial, print_request(Api::Constants::B_ORDER_OFFICIAL_PRICE_METHOD, payload))
    end

    def border_official_detail(**payload)
      execute(Api::BOrderOfficial, print_request(Api::Constants::DETAIL, payload))
    end

    def corder_order(**payload)
      execute(Api::COrder, print_request(Api::Constants::C_ORDER_METHOD, payload))
    end

    def corder_cancel(**payload)
      execute(Api::COrder, print_request(Api::Constants::CANCEL_METHOD, payload))
    end

    def corder_price(**payload)
      execute(Api::COrder, print_request(Api::Constants::C_ORDER_PRICE_METHOD, payload))
    end

    def same_city_order(**payload)
      execute(Api::SameCityOrder, print_request(Api::Constants::ORDER, payload))
    end

    def bsamecity_price(**payload)
      execute(Api::BsameCityExpress, print_request(Api::Constants::PRICE, payload))
    end

    def bsamecity_order(**payload)
      execute(Api::BsameCityExpress, print_request(Api::Constants::BSAMECITY_ORDER, payload))
    end

    def bsamecity_precancel(**payload)
      execute(Api::BsameCityExpress, print_request(Api::Constants::BSAMECITY_PRECANCEL, payload))
    end

    def bsamecity_cancel(**payload)
      execute(Api::BsameCityExpress, print_request(Api::Constants::BSAMECITY_CANCEL, payload))
    end

    def bsamecity_addfee(**payload)
      execute(Api::BsameCityExpress, print_request(Api::Constants::BSAMECITY_ADDFEE, payload))
    end

    def price_query(**payload)
      execute(Api::PriceQuery, print_request(Api::Constants::PRICE, payload))
    end

    def pickup_code_register(**payload)
      execute(Api::PickupCode, print_request(Api::Constants::PICKUP_CODE_REGISTER_METHOD, payload))
    end

    def pickup_code_query(**payload)
      execute(Api::PickupCode, print_request(Api::Constants::PICKUP_CODE_QUERY_METHOD, payload))
    end

    def send_sms(**params)
      effective_user_id = params.delete(:userid) || params.delete(:user_id) || user_id
      raise ArgumentError, "userid is required" if effective_user_id.to_s.empty?

      execute(Api::SendSms, params.merge(userid: effective_user_id, sign: SignUtils.sms_sign(key, effective_user_id)))
    end

    def express_reachable(**payload)
      execute(Api::ExpressReachable, print_request(Api::Constants::REACHABLE_METHOD, payload))
    end

    def international_shipment(**payload)
      execute(Api::InternationalShipment, print_request(Api::Constants::ORDER, payload))
    end

    def third_auth(**payload)
      execute(Api::ThirdAuth, print_request(nil, payload))
    end

    def third_platform_store_auth(**payload)
      execute(Api::ThirdPlatformStoreAuth, third_platform_request(payload))
    end

    def third_platform_commit_task(**payload)
      execute(Api::ThirdPlatformOrderCommitTask, third_platform_request(payload))
    end

    def third_platform_upload_num(**payload)
      execute(Api::ThirdPlatformOrderUploadNum, third_platform_request(payload))
    end

    def third_platform_rest(**payload)
      execute(Api::ThirdPlatformRest, print_request(Api::Constants::THIRD_PLATFORM_REST, payload))
    end

    def elec_detocr(**payload)
      execute(Api::ElecDetocr, print_request(nil, payload))
    end

    private

    def query_request(payload)
      raise ArgumentError, "customer is required" if customer.to_s.empty?

      param = json_param(payload)
      {
        param: param,
        customer: customer,
        sign: SignUtils.query_sign(param, key, customer)
      }
    end

    def subscribe_request(payload)
      normalized = stringify_keys(payload)
      normalized["key"] ||= key

      {
        schema: Api::Constants::SUBSCRIBE_SCHEMA,
        param: JSON.generate(normalized)
      }
    end

    def print_request(method, payload)
      timestamp = timestamp_ms
      param = json_param(payload)
      request = {
        key: key,
        sign: SignUtils.print_sign(param, timestamp, key, secret),
        t: timestamp,
        param: param
      }
      request[:method] = method unless method.nil?
      request
    end

    def third_platform_request(payload)
      param = json_param(payload)
      {
        key: key,
        sign: SignUtils.sign("#{param}#{key}#{secret}"),
        param: param
      }
    end

    def json_param(payload)
      JSON.generate(stringify_keys(payload))
    end

    def stringify_keys(hash)
      hash.each_with_object({}) do |(key, value), memo|
        memo[key.to_s] = value.is_a?(Hash) ? stringify_keys(value) : value
      end
    end

    def timestamp_ms
      (Time.now.to_f * 1000).to_i.to_s
    end
  end
end
