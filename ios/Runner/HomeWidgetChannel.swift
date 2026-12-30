import Flutter
import UIKit
import WidgetKit

/// The app's side of the widgets, used by `channel_home_widget_gateway.dart`.
class HomeWidgetChannel: NSObject, FlutterPlugin, FlutterSceneLifeCycleDelegate {
  private let channel: FlutterMethodChannel
  private var link: String?

  private init(_ channel: FlutterMethodChannel) { self.channel = channel }

  static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(
      name: "com.ashiq.tasbih/home_widget", binaryMessenger: registrar.messenger())
    let instance = HomeWidgetChannel(channel)
    registrar.addMethodCallDelegate(instance, channel: channel)
    registrar.addSceneDelegate(instance)
  }

  func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    do {
      switch call.method {
      case "takeCounts":
        let state = try WidgetStore.shared.update { $0.seal() }.state
        result(String(decoding: try JSONEncoder().encode(state.waiting), as: UTF8.self))
      case "publish":
        guard let arguments = call.arguments as? [String: Any],
          let snapshot = arguments["snapshot"] as? String,
          let applied = arguments["applied"] as? [String]
        else {
          result(FlutterError(code: "arguments", message: nil, details: nil))
          return
        }
        let changed = try WidgetStore.shared.update {
          $0.publish(snapshot, applied: Set(applied))
        }.changed
        // iOS limits how often widgets reload, so only when they show something new.
        if changed { WidgetCenter.shared.reloadAllTimelines() }
        result(nil)
      case "takeLink":
        result(link)
        link = nil
      default:
        result(FlutterMethodNotImplemented)
      }
    } catch {
      result(FlutterError(code: "storage", message: error.localizedDescription, details: nil))
    }
  }

  func scene(
    _ scene: UIScene, willConnectTo session: UISceneSession,
    options connectionOptions: UIScene.ConnectionOptions?
  ) -> Bool {
    open(connectionOptions?.urlContexts ?? [])
  }

  func scene(_ scene: UIScene, openURLContexts URLContexts: Set<UIOpenURLContext>) -> Bool {
    open(URLContexts)
  }

  /// Remembers the link until Flutter asks for it. Returns whether it came from a widget.
  private func open(_ contexts: Set<UIOpenURLContext>) -> Bool {
    let prefix = "tasbih-widget:"
    guard let url = contexts.first(where: { $0.url.absoluteString.hasPrefix(prefix) })?.url
    else { return false }
    link = String(url.absoluteString.dropFirst(prefix.count))
    channel.invokeMethod("opened", arguments: nil)
    return true
  }
}
