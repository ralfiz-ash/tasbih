import SwiftUI
import WidgetKit

/// Colours of the app; see lib/core/theme.
struct WidgetLook {
  let dark: Bool

  /// Uses the theme chosen in the app, or that of the phone.
  init(appearance: String?, system: ColorScheme) {
    switch appearance {
    case "dark": dark = true
    case "light": dark = false
    default: dark = system == .dark
    }
  }

  static let gold = Color(red: 0xF9 / 255, green: 0xCF / 255, blue: 0x3A / 255)
  static let goldEnd = Color(red: 0xEB / 255, green: 0x8F / 255, blue: 0x1E / 255)
  static let violet = Color(red: 0x7B / 255, green: 0x5C / 255, blue: 0xF0 / 255)

  var hero: Color {
    dark
      ? Color(red: 0x20 / 255, green: 0x16 / 255, blue: 0x3A / 255)
      : Color(red: 0x1A / 255, green: 0x11 / 255, blue: 0x28 / 255)
  }
  var card: Color { dark ? Color(red: 0x1D / 255, green: 0x1C / 255, blue: 0x23 / 255) : .white }
  var text: Color {
    dark
      ? Color(red: 0xF2 / 255, green: 0xF1 / 255, blue: 0xF5 / 255)
      : Color(red: 0x1A / 255, green: 0x11 / 255, blue: 0x28 / 255)
  }
  var muted: Color {
    dark
      ? Color(red: 0xAB / 255, green: 0xA8 / 255, blue: 0xB5 / 255)
      : Color(red: 0x5F / 255, green: 0x5C / 255, blue: 0x6B / 255)
  }
}

struct WidgetProgressBar: View {
  /// From 0 to 1.
  let fraction: Double

  var body: some View {
    GeometryReader { space in
      ZStack(alignment: .leading) {
        Capsule().fill(Color.gray.opacity(0.25))
        Capsule()
          .fill(
            LinearGradient(
              colors: [WidgetLook.gold, WidgetLook.goldEnd], startPoint: .leading,
              endPoint: .trailing)
          )
          .frame(width: space.size.width * min(max(fraction, 0), 1))
      }
    }
    .frame(height: 6)
    .accessibilityHidden(true)
  }
}

extension View {
  /// The background of the whole widget, in the way each iOS version expects it.
  @ViewBuilder
  func widgetBackground(_ color: Color) -> some View {
    if #available(iOS 17.0, *) {
      containerBackground(color, for: .widget)
    } else {
      padding().frame(maxWidth: .infinity, maxHeight: .infinity).background(color)
    }
  }

  /// The language of the app can differ from that of the phone.
  func widgetLanguage(_ language: String?) -> some View {
    environment(\.layoutDirection, language == "ar" ? .rightToLeft : .leftToRight)
  }
}

/// The digits and separators the app uses.
func widgetNumber(_ value: Int, language: String?) -> String {
  let formatter = NumberFormatter()
  formatter.numberStyle = .decimal
  formatter.locale = Locale(
    identifier: language == "ar" ? "ar_EG@numbers=arab" : language ?? "en")
  return formatter.string(from: value as NSNumber) ?? "\(value)"
}
