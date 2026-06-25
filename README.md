# Kuaidi100 SDK Ruby

Ruby SDK for Kuaidi100 APIs, generated from the `java-demo-master` request/signing flow.

## Installation

Add the local gem to your application's Gemfile:

```ruby
gem "kuaidi100_sdk", path: "../kuaidi100-sdk-ruby"
```

Then run:

```sh
bundle install
```

## Configuration

```ruby
client = Kuaidi100Sdk::Client.new(
  key: ENV.fetch("KUAIDI100_KEY"),
  customer: ENV["KUAIDI100_CUSTOMER"],
  secret: ENV["KUAIDI100_SECRET"],
  user_id: ENV["KUAIDI100_SMS_USER_ID"]
)
```

Do not commit Kuaidi100 credentials. Use environment variables or deployment configuration.

## High-Level Usage

Realtime tracking query:

```ruby
result = client.query_track(
  com: "yuantong",
  num: "YT9383342193097",
  phone: "17725390266"
)

puts result.status
puts result.json
```

Label V2 order:

```ruby
result = client.label_v2_order(
  kuaidicom: "shunfeng",
  orderId: "order-10001",
  cargo: "文件"
)
```

Pickup code register:

```ruby
result = client.pickup_code_register(
  kuaidicom: "yuantong",
  kuaidinum: "YT2574351128070",
  receiverPhone: "17702536051",
  callbackUrl: "https://example.com/kuaidi100/pickup-code"
)
```

## Low-Level Usage

The low-level API layer mirrors the Java SDK. You may build `param`, `sign`, and `method` yourself and call the exact API wrapper.

```ruby
param = JSON.generate("com" => "yuantong", "num" => "YT9383342193097")

request = {
  param: param,
  customer: ENV.fetch("KUAIDI100_CUSTOMER"),
  sign: Kuaidi100Sdk::SignUtils.query_sign(
    param,
    ENV.fetch("KUAIDI100_KEY"),
    ENV.fetch("KUAIDI100_CUSTOMER")
  )
}

result = Kuaidi100Sdk::Api::QueryTrack.new.execute(request)
```

## API Coverage

The low-level layer includes Ruby classes for all Java API classes:

`AddressResolution`, `AutoNum`, `BOrder`, `BOrderOfficial`, `BsameCityExpress`, `CloudPrintAttachment`, `CloudPrintCommand`, `CloudPrintCustom`, `CloudPrintOld`, `CloudPrintParcelsBill`, `COrder`, `ElecDetocr`, `ExpressReachable`, `IntAddressResolution`, `InternationalShipment`, `LabelCancel`, `LabelV2`, `PickupCode`, `PriceQuery`, `PrintCloud`, `PrintHtml`, `PrintImg`, `QueryTrack`, `QueryTrackMap`, `SameCityOrder`, `SendSms`, `Subscribe`, `SubscribeWithMap`, `ThirdAuth`, `ThirdPlatformOrderCommitTask`, `ThirdPlatformOrderUploadNum`, `ThirdPlatformRest`, and `ThirdPlatformStoreAuth`.

## Testing

Tests use fake transports and do not call real Kuaidi100 endpoints.

```sh
bundle exec rake test
```
