# frozen_string_literal: true

require "test_helper"

class SignUtilsTest < Minitest::Test
  def test_sign_returns_uppercase_md5
    assert_equal Digest::MD5.hexdigest("abc").upcase, Kuaidi100Sdk::SignUtils.sign("abc")
  end

  def test_query_sign_matches_java_formula
    assert_equal Kuaidi100Sdk::SignUtils.sign("paramkeycustomer"), Kuaidi100Sdk::SignUtils.query_sign("param", "key", "customer")
  end

  def test_print_sign_matches_java_formula
    assert_equal Kuaidi100Sdk::SignUtils.sign("param123keysecret"), Kuaidi100Sdk::SignUtils.print_sign("param", "123", "key", "secret")
  end

  def test_cloud_sign_matches_java_formula
    assert_equal Kuaidi100Sdk::SignUtils.sign("keysecret"), Kuaidi100Sdk::SignUtils.cloud_sign("key", "secret")
  end

  def test_sms_sign_matches_java_formula
    assert_equal Kuaidi100Sdk::SignUtils.sign("keyuser"), Kuaidi100Sdk::SignUtils.sms_sign("key", "user")
  end
end
