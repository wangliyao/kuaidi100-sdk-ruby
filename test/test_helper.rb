# frozen_string_literal: true

$LOAD_PATH.unshift File.expand_path("../lib", __dir__)

require "minitest/autorun"
require "digest"
require "json"
require "stringio"
require "kuaidi100_sdk"
