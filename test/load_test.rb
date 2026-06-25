# frozen_string_literal: true

require "test_helper"

class Kuaidi100SdkLoadTest < Minitest::Test
  def test_version_is_defined
    refute_nil Kuaidi100Sdk::VERSION
  end
end
