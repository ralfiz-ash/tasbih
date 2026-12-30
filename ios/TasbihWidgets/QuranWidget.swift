import SwiftUI
import WidgetKit

struct QuranEntry: TimelineEntry {
  let date: Date
  let state: WidgetState

  static let sample = QuranEntry(
    date: Date(),
    state: WidgetState(
      snapshotJSON: """
        {"date":"","language":"en","appearance":"system","labels":{},"counters":[],
        "reading":{"title":"Continue reading","place":"Al-Baqara 255","detail":"Page 42 · Juz 3",
        "khatm":{"title":"Khatm","percent":6,"label":"6% read"}}}
        """))
}

struct QuranProvider: TimelineProvider {
  func placeholder(in context: Context) -> QuranEntry { .sample }

  func getSnapshot(in context: Context, completion: @escaping (QuranEntry) -> Void) {
    let state = WidgetStore.shared.read()
    let empty = state.snapshot?.reading.place == nil
    completion(context.isPreview && empty ? .sample : QuranEntry(date: Date(), state: state))
  }

  /// Nothing here depends on the time; the app reloads the widget after a change.
  func getTimeline(in context: Context, completion: @escaping (Timeline<QuranEntry>) -> Void) {
    completion(
      Timeline(
        entries: [QuranEntry(date: Date(), state: WidgetStore.shared.read())], policy: .never))
  }
}

/// Never changes the reading progress; a tap only opens the reader.
struct QuranWidgetView: View {
  let entry: QuranEntry
  @Environment(\.colorScheme) private var system

  var body: some View {
    let snapshot = entry.state.snapshot
    let look = WidgetLook(appearance: snapshot?.appearance, system: system)
    VStack(alignment: .leading, spacing: 3) {
      if let reading = snapshot?.reading {
        Text(reading.title)
          .font(.footnote.weight(.semibold))
          .foregroundColor(WidgetLook.gold)
        if let place = reading.place {
          Text(place)
            .font(.title3.weight(.bold))
            .foregroundColor(.white)
            .minimumScaleFactor(0.6)
        }
        Text(reading.detail)
          .font(.footnote)
          .foregroundColor(.white.opacity(0.72))
          .lineLimit(reading.place == nil ? 3 : 1)
          .minimumScaleFactor(0.8)
        if let khatm = reading.khatm {
          Spacer(minLength: 0)
          Text(khatm.title).font(.footnote).foregroundColor(.white)
          Text(khatm.label).font(.caption).foregroundColor(.white.opacity(0.72))
          WidgetProgressBar(fraction: Double(khatm.percent) / 100)
        }
      } else {
        Text("Quran").font(.headline).foregroundColor(WidgetLook.gold)
        Text("Open Tasbih to set up this widget.")
          .font(.footnote)
          .foregroundColor(.white.opacity(0.72))
          .lineLimit(4)
      }
    }
    .lineLimit(1)
    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
    .widgetURL(URL(string: "tasbih-widget:quran"))
    .widgetLanguage(snapshot?.language)
    .widgetBackground(look.hero)
  }
}

struct QuranWidget: Widget {
  var body: some WidgetConfiguration {
    StaticConfiguration(kind: "QuranWidget", provider: QuranProvider()) {
      QuranWidgetView(entry: $0)
    }
    .configurationDisplayName("Quran")
    .description("Continue reading where you stopped, with your khatm progress.")
    .supportedFamilies([.systemSmall, .systemMedium])
  }
}
