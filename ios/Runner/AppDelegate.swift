import UIKit
import Flutter
import PDFKit

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)
    
    // Register our PDF renderer plugin
    if #available(iOS 11.0, *) {
        let controller = window?.rootViewController as! FlutterViewController
        let pdfChannel = FlutterMethodChannel(
            name: "com.emudhra.emSigner/pdf_render",
            binaryMessenger: controller.binaryMessenger)
        let pdfInstance = PdfRendererPlugin()
        pdfChannel.setMethodCallHandler(pdfInstance.handle)
    }
    
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
  override func application(_ app: UIApplication, open url: URL, options: [UIApplication.OpenURLOptionsKey : Any] = [:]) -> Bool {
  // Let Flutter handle the URL
  return super.application(app, open: url, options: options)
}
}
