Pod::Spec.new do |spec|
  spec.name = 'NumberTideSDK'
  spec.version = '1.0.0'
  spec.summary = 'NumberTide iOS SDK binary distribution.'
  spec.description = <<-DESC
    NumberTideSDK provides the remote configuration, WebView bridge, deep-link,
    attribution handoff, media selection, image saving, and push handoff APIs.
  DESC
  spec.homepage = 'https://github.com/NumberTide/TideAction'
  spec.license = { :type => 'Proprietary', :text => 'Copyright NumberTide. All rights reserved.' }
  spec.author = { 'NumberTide' => 'NumberTide' }
  spec.source = {
    :git => 'https://github.com/NumberTide/TideAction.git',
    :tag => spec.version.to_s
  }

  spec.platform = :ios, '15.0'
  spec.requires_arc = true
  spec.static_framework = true
  spec.module_name = 'NumberTideSDK'
  # XCFramework 外层名称必须与内部 NumberTideSDK.framework 一致，
  # 否则 CocoaPods 会生成错误的 -framework NumberTideSDKStatic 链接参数。
  spec.vendored_frameworks = 'NumberTideSDK.xcframework'

  spec.frameworks = [
    'UIKit',
    'WebKit',
    'UserNotifications',
    'AdSupport',
    'AppTrackingTransparency'
  ]
  spec.dependency 'airbridge-ios-sdk', '4.12.0'
  spec.user_target_xcconfig = {
    'OTHER_LDFLAGS' => '$(inherited) -ObjC'
  }
end
