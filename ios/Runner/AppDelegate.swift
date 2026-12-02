import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    FlutterMethodChannel(name: "strivo/storage", binaryMessenger: engineBridge.applicationRegistrar.messenger())
      .setMethodCallHandler { call, result in
        guard let args = call.arguments as? [String: String], let key = args["key"] else {
          result(FlutterError(code: "invalid_key", message: "Missing key", details: nil))
          return
        }
        switch call.method {
        case "read": result(UserDefaults.standard.string(forKey: key))
        case "write":
          guard let value = args["value"] else {
            result(FlutterError(code: "invalid_value", message: "Missing value", details: nil))
            return
          }
          UserDefaults.standard.set(value, forKey: key)
          result(nil)
        default: result(FlutterMethodNotImplemented)
        }
      }
  }
}
