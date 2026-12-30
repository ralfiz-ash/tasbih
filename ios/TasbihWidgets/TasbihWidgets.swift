import SwiftUI
import WidgetKit

@main
enum TasbihWidgets {
  static func main() {
    if #available(iOS 17.0, *) {
      InteractiveWidgets.main()
    } else {
      BasicWidgets.main()
    }
  }
}

@available(iOS 17.0, *)
struct InteractiveWidgets: WidgetBundle {
  var body: some Widget {
    DhikrWidget()
    QuranWidget()
  }
}

struct BasicWidgets: WidgetBundle {
  var body: some Widget {
    RecentDhikrWidget()
    QuranWidget()
  }
}
