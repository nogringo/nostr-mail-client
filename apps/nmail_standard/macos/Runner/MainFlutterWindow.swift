import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  private var menuBarChannel: FlutterMethodChannel?

  override func awakeFromNib() {
    let flutterViewController = FlutterViewController()
    let windowFrame = self.frame
    self.contentViewController = flutterViewController
    self.setFrame(windowFrame, display: true)

    RegisterGeneratedPlugins(registry: flutterViewController)
    connectMenuBar(flutterViewController.engine.binaryMessenger)

    super.awakeFromNib()
  }

  /// The other end is AppMenuBar, in Dart.
  private func connectMenuBar(_ messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(
      name: "app.nostrmail.client/menu_bar", binaryMessenger: messenger)
    channel.setMethodCallHandler { [weak self] call, result in
      if let arguments = call.arguments as? [String: Any] {
        self?.updateMenu(
          NSApp.mainMenu,
          titles: arguments["titles"] as? [String: String] ?? [:],
          flutterItems: arguments["flutterItems"] as? [String] ?? [])
      }
      result(nil)
    }
    menuBarChannel = channel
  }

  private func updateMenu(_ menu: NSMenu?, titles: [String: String], flutterItems: [String]) {
    for item in menu?.items ?? [] {
      if let id = item.identifier?.rawValue {
        item.title = titles[id] ?? item.title
        item.submenu?.title = item.title
        // Not set in MainMenu.xib: AppKit only adds dictation and emoji to a
        // menu that has the standard actions (copy:, paste:, etc.) at launch.
        if flutterItems.contains(id) {
          item.action = #selector(selectInFlutter(_:))
        }
      }
      updateMenu(item.submenu, titles: titles, flutterItems: flutterItems)
    }
  }

  @objc private func selectInFlutter(_ item: NSMenuItem) {
    menuBarChannel?.invokeMethod("select", arguments: item.identifier?.rawValue)
  }

  // A right click leaves the app inactive, and Flutter only tracks the mouse
  // in the key window: menus opened that way got no hover.
  override func sendEvent(_ event: NSEvent) {
    if event.type == .rightMouseDown && !isKeyWindow {
      NSApp.activate(ignoringOtherApps: true)
      makeKeyAndOrderFront(nil)
    }
    super.sendEvent(event)
  }
}
