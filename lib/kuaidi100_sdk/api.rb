# frozen_string_literal: true

require "cgi"

require_relative "api/constants"
require_relative "api/base"

module Kuaidi100Sdk
  module Api
    class AddressResolution < Base
      URL = Constants::ADDRESS_RESOLUTION_URL
    end

    class AutoNum < Base
      def api_url(params = {})
        format(Constants::AUTO_NUM_URL, CGI.escape(params.fetch(:num).to_s), CGI.escape(params.fetch(:key).to_s))
      end
    end

    class BOrder < Base
      URL = Constants::B_ORDER_URL
    end

    class BOrderOfficial < Base
      URL = Constants::B_ORDER_OFFICIAL_URL
    end

    class BsameCityExpress < Base
      URL = Constants::BSAMECITY_URL
    end

    class CloudPrintAttachment < Base
      def execute(params = {})
        file = params.fetch(:file)
        transport.post_file(cloud_print_url(params, Constants::CLOUD_PRINT_ATTACHMENT_METHOD), file: file)
      end

      private

      def cloud_print_url(params, method)
        format(
          Constants::CLOUD_PRINT_URL,
          CGI.escape(method.to_s),
          CGI.escape(params.fetch(:t).to_s),
          CGI.escape(params.fetch(:key).to_s),
          CGI.escape(params.fetch(:sign).to_s),
          CGI.escape(params.fetch(:param).to_s)
        )
      end
    end

    class CloudPrintCustom < Base
      def execute(params = {})
        transport.post_form(cloud_print_url(params, Constants::CLOUD_PRINT_CUSTOM_METHOD), params)
      end

      private

      def cloud_print_url(params, method)
        format(
          Constants::CLOUD_PRINT_URL,
          CGI.escape(method.to_s),
          CGI.escape(params.fetch(:t).to_s),
          CGI.escape(params.fetch(:key).to_s),
          CGI.escape(params.fetch(:sign).to_s),
          CGI.escape(params.fetch(:param).to_s)
        )
      end
    end

    class CloudPrintCommand < Base
      URL = Constants::ELECTRONIC_ORDER_PRINT_URL
    end

    class CloudPrintOld < Base
      URL = Constants::ELECTRONIC_ORDER_PRINT_URL
    end

    class CloudPrintParcelsBill < Base
      URL = Constants::BILL_PARCELS_URL
    end

    class COrder < Base
      URL = Constants::C_ORDER_URL
    end

    class ElecDetocr < Base
      URL = Constants::ELEC_DETOCR_URL
    end

    class ExpressReachable < Base
      URL = Constants::REACHABLE_URL
    end

    class IntAddressResolution < Base
      URL = Constants::INTADDRESS_RESOLUTION_URL
    end

    class InternationalShipment < Base
      URL = Constants::INTERNATIONAL_SHIPMENT_URL
    end

    class LabelCancel < Base
      URL = Constants::ELECTRONIC_ORDER_HTML_URL
    end

    class LabelV2 < Base
      URL = Constants::NEW_TEMPLATE_URL
    end

    class PickupCode < Base
      def api_url(params = {})
        method = params[:method].to_s
        return Constants::PICKUP_CODE_QUERY_URL if method == Constants::PICKUP_CODE_QUERY_METHOD

        Constants::PICKUP_CODE_REGISTER_URL
      end
    end

    class PriceQuery < Base
      URL = Constants::NEW_TEMPLATE_URL
    end

    class PrintCloud < Base
      URL = Constants::ELECTRONIC_ORDER_PRINT_URL
    end

    class PrintHtml < Base
      URL = Constants::ELECTRONIC_ORDER_HTML_URL
    end

    class PrintImg < Base
      URL = Constants::ELECTRONIC_ORDER_PIC_URL
    end

    class QueryTrack < Base
      URL = Constants::QUERY_URL
    end

    class QueryTrackMap < Base
      URL = Constants::QUERY_MAP_VIEW_URL
    end

    class SameCityOrder < Base
      URL = Constants::SAME_CITY_ORDER_URL
    end

    class SendSms < Base
      URL = Constants::SEND_SMS_URL
    end

    class Subscribe < Base
      URL = Constants::SUBSCRIBE_URL
    end

    class SubscribeWithMap < Base
      URL = Constants::SUBSCRIBE_WITH_MAP_URL
    end

    class ThirdAuth < Base
      URL = Constants::THIRD_AUTH_URL
    end

    class ThirdPlatformOrderCommitTask < Base
      URL = Constants::THIRD_PLATFORM_ORDER_COMMIT_TASK
    end

    class ThirdPlatformOrderUploadNum < Base
      URL = Constants::THIRD_PLATFORM_ORDER_UPLOAD_NUM
    end

    class ThirdPlatformRest < Base
      URL = Constants::ELECTRONIC_ORDER_HTML_URL
    end

    class ThirdPlatformStoreAuth < Base
      URL = Constants::THIRD_PLATFORM_ORDER_SHOP_AUTHORIZE_URL
    end
  end
end
