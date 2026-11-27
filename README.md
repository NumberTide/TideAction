# NumberTideSDK

NumberTideSDK 的远程 CocoaPods 静态二进制发行仓库。仓库只包含公开头文件、隐私清单和静态 `NumberTideSDK.xcframework`，不包含 SDK 源码。

## 安装

在使用方工程的 `Podfile` 中添加：

```ruby
platform :ios, '15.0'

target 'YourApp' do
  use_frameworks!

  pod 'NumberTideSDK',
      :git => 'https://github.com/NumberTide/TideAction.git',
      :tag => '1.0.0'
end
```

然后执行：

```bash
pod install
```

后续请使用生成的 `.xcworkspace` 打开工程。

## 引入 SDK

```objc
#import <NumberTideSDK/NumberTideSDK.h>
```

SDK 初始化需要一个 HTTPS 远程 JSON 地址：

```objc
NSURL *remoteURL = [NSURL URLWithString:@"https://example.com/config.json"];
NumberTideSDKConfiguration *configuration =
    [[NumberTideSDKConfiguration alloc] initWithNumberTideWaveEntryURL:remoteURL];
configuration.numberTideAppURLScheme = @"your-app-scheme";

NSError *error = nil;
NumberTideSDK *sdk = NumberTideSDK.numberTideShared;
if ([sdk numberTideStartWithConfiguration:configuration error:&error]) {
    [sdk numberTidePrepareWithCompletion:^(BOOL success, NSError *prepareError) {
        if (!success) {
            return;
        }
        // 远程 JSON 已下载、解析和校验，可继续创建并挂载 WKWebView。
    }];
}
```

`numberTidePrepareWithCompletion:` 每次都会重新请求远程 JSON，不使用旧 JSON 缓存。

## 工程配置

使用方需要根据实际功能配置：

- `NSUserTrackingUsageDescription`：申请 ATT 时使用。
- `NSPhotoLibraryAddUsageDescription`：保存图片时使用。
- URL Types：配置与 `numberTideAppURLScheme` 相同的 URL Scheme。
- Push Notifications：使用 SDK 推送功能时启用，并配置有效描述文件。
- Associated Domains：使用 Universal Link 时添加对应的 `applinks:` 域名。

相册选择使用 `PHPickerViewController`，不需要完整照片图库读取权限。

## 版本更新

将 Podfile 中的 Tag 更新到新版本后执行：

```bash
pod update NumberTideSDK
```
