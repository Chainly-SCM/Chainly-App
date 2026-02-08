import Flutter
import UIKit
import PhotosUI

@main
@objc class AppDelegate: FlutterAppDelegate {
  @available(iOS 14, *)
  var videoPicker: VideoPickerController?
  
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)
    
    // Setup native video picker channel
    let controller = window?.rootViewController as! FlutterViewController
    let methodChannel = FlutterMethodChannel(
      name: "com.chainly/videoPicker",
      binaryMessenger: controller.binaryMessenger
    )
    
    methodChannel.setMethodCallHandler { [weak self] (call: FlutterMethodCall, result: @escaping FlutterResult) in
      switch call.method {
      case "pickVideo":
        if #available(iOS 14, *) {
          self?.videoPicker = VideoPickerController()
          self?.videoPicker?.pickVideo(from: controller) { videoURL in
            if let url = videoURL {
              result(url.path)
            } else {
              result(nil)
            }
          }
        } else {
          result(FlutterError(code: "UNAVAILABLE", message: "Video picker requires iOS 14 or later", details: nil))
        }
      default:
        result(FlutterMethodNotImplemented)
      }
    }
    
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
