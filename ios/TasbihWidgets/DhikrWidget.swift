import AppIntents
import SwiftUI
import WidgetKit

struct DhikrEntry: TimelineEntry {
  let date: Date
  let state: WidgetState
  /// Nil shows the most recently used dhikr.
  let dhikrId: Int?
  var showArabic = true

  /// Today's count starts again at zero at midnight, so there is one entry for now and one for then.
  static func timeline(dhikrId: Int?, showArabic: Bool = true) -> Timeline<DhikrEntry> {
    let state = WidgetStore.shared.read()
    let now = Date()
    let calendar = Calendar.current
    let midnight = calendar.startOfDay(for: calendar.date(byAdding: .day, value: 1, to: now)!)
    return Timeline(
      entries: [now, midnight].map {
        DhikrEntry(date: $0, state: state, dhikrId: dhikrId, showArabic: showArabic)
      },
      policy: .atEnd)
  }

  static let sample = DhikrEntry(
    date: Date(),
    state: WidgetState(
      snapshotJSON: """
        {"date":"\(WidgetStore.day())","language":"en","appearance":"system",
        "labels":{"today":"Today","overall":"Overall","count":"","empty":"","missing":"","goal":"%1 / %2"},
        "counters":[{"id":1,"title":"SubhanAllah","arabic":"سُبْحَانَ اللَّهِ","total":1250,"today":20,
        "goal":33,"usedAt":0}],"reading":{"title":"","detail":""}}
        """),
    dhikrId: nil)
}

struct DhikrWidgetView: View {
  let entry: DhikrEntry
  @Environment(\.colorScheme) private var system
  @Environment(\.widgetFamily) private var family

  var body: some View {
    let snapshot = entry.state.snapshot
    let look = WidgetLook(appearance: snapshot?.appearance, system: system)
    let all = entry.state.dhikr(on: WidgetStore.day(entry.date))
    let dhikr = entry.dhikrId.map { id in all.first { $0.id == id } } ?? all.first
    Group {
      if let snapshot, let dhikr {
        content(dhikr, snapshot, look)
          .widgetURL(URL(string: "tasbih-widget:dhikr/\(dhikr.id)"))
      } else {
        message(snapshot, look)
          .widgetURL(URL(string: "tasbih-widget:app"))
      }
    }
    .widgetLanguage(snapshot?.language)
    .widgetBackground(look.card)
  }

  private func message(_ snapshot: WidgetSnapshot?, _ look: WidgetLook) -> some View {
    let key = snapshot?.counters.isEmpty == false ? "missing" : "empty"
    return Group {
      if let text = snapshot?.labels[key] {
        Text(text)
      } else {
        Text("Open Tasbih to set up this widget.")
      }
    }
    .font(.subheadline)
    .foregroundColor(look.text)
    .multilineTextAlignment(.center)
    .minimumScaleFactor(0.7)
    .frame(maxWidth: .infinity, maxHeight: .infinity)
  }

  @ViewBuilder
  private func content(_ dhikr: DhikrView, _ snapshot: WidgetSnapshot, _ look: WidgetLook)
    -> some View
  {
    if family == .systemSmall {
      VStack(alignment: .leading, spacing: 4) {
        HStack(alignment: .top, spacing: 8) {
          titles(dhikr, look)
          button(dhikr, snapshot, look, size: 44)
        }
        Spacer(minLength: 0)
        counts(dhikr, snapshot, look)
      }
    } else {
      HStack(spacing: 16) {
        VStack(alignment: .leading, spacing: 4) {
          titles(dhikr, look)
          Spacer(minLength: 0)
          counts(dhikr, snapshot, look)
        }
        button(dhikr, snapshot, look, size: 72)
      }
    }
  }

  private func titles(_ dhikr: DhikrView, _ look: WidgetLook) -> some View {
    VStack(alignment: .leading, spacing: 2) {
      Text(dhikr.title)
        .font(.subheadline.weight(.semibold))
        .foregroundColor(look.text)
      if entry.showArabic, let arabic = dhikr.arabic, arabic != dhikr.title {
        Text(arabic)
          .font(.footnote)
          .foregroundColor(look.muted)
      }
    }
    .lineLimit(1)
    .frame(maxWidth: .infinity, alignment: .leading)
  }

  @ViewBuilder
  private func counts(_ dhikr: DhikrView, _ snapshot: WidgetSnapshot, _ look: WidgetLook)
    -> some View
  {
    let total = widgetNumber(dhikr.total, language: snapshot.language)
    let count = widgetNumber(dhikr.today, language: snapshot.language)
    let label = snapshot.labels["today"] ?? ""
    Text(total)
      .font(.system(size: 36, weight: .bold, design: .rounded))
      .foregroundColor(look.text)
      .lineLimit(1)
      .minimumScaleFactor(0.3)
      .accessibilityLabel("\(snapshot.labels["overall"] ?? "") \(total)")
    Group {
      if let goal = dhikr.goal {
        let both = (snapshot.labels["goal"] ?? "%1 / %2")
          .replacingOccurrences(of: "%1", with: count)
          .replacingOccurrences(
            of: "%2", with: widgetNumber(goal, language: snapshot.language))
        Text("\(label) \(both)")
      } else {
        Text("\(label) \(count)")
      }
    }
    .font(.footnote)
    .foregroundColor(look.muted)
    .lineLimit(1)
    .minimumScaleFactor(0.5)
    if let goal = dhikr.goal {
      WidgetProgressBar(fraction: Double(dhikr.today) / Double(goal))
    }
  }

  /// Counts from iOS 17 on. Earlier versions have no buttons in widgets; an arrow shows that a tap
  /// opens the dhikr in the app.
  @ViewBuilder
  private func button(
    _ dhikr: DhikrView, _ snapshot: WidgetSnapshot, _ look: WidgetLook, size: CGFloat
  ) -> some View {
    if #available(iOS 17.0, *) {
      Button(intent: CountDhikrIntent(dhikrId: dhikr.id)) {
        circle("plus", look, size: size)
      }
      .buttonStyle(.plain)
      .accessibilityLabel("\(snapshot.labels["count"] ?? ""), \(dhikr.title)")
    } else {
      circle("arrow.up.forward", look, size: size).accessibilityHidden(true)
    }
  }

  private func circle(_ symbol: String, _ look: WidgetLook, size: CGFloat) -> some View {
    Image(systemName: symbol)
      .font(.system(size: size * 0.42, weight: .bold))
      .foregroundColor(WidgetLook.gold)
      .frame(width: size, height: size)
      .background(Circle().fill(look.hero))
      .overlay(Circle().strokeBorder(look.dark ? WidgetLook.violet : .clear, lineWidth: 1.5))
      .contentShape(Circle())
  }
}

// MARK: - iOS 17 and later: choosing a dhikr and counting

@available(iOS 17.0, *)
struct CountDhikrIntent: AppIntent {
  static let title: LocalizedStringResource = "Count once"
  static let isDiscoverable = false

  @Parameter(title: "Dhikr")
  var dhikrId: Int

  init() {}

  init(dhikrId: Int) { self.dhikrId = dhikrId }

  /// Runs in the widget extension, once for each tap.
  func perform() async throws -> some IntentResult {
    try WidgetStore.shared.update { $0.count(dhikrId, on: WidgetStore.day()) }
    // iOS redraws the tapped widget by itself; others may show the same dhikr.
    WidgetCenter.shared.reloadTimelines(ofKind: DhikrWidget.kind)
    return .result()
  }
}

@available(iOS 17.0, *)
struct DhikrEntity: AppEntity {
  static let typeDisplayRepresentation: TypeDisplayRepresentation = "Dhikr"
  static let defaultQuery = DhikrQuery()

  let id: Int
  let title: String
  let arabic: String?

  var displayRepresentation: DisplayRepresentation {
    DisplayRepresentation(title: "\(title)", subtitle: arabic.map { "\($0)" })
  }
}

@available(iOS 17.0, *)
struct DhikrQuery: EntityQuery {
  func suggestedEntities() async throws -> [DhikrEntity] {
    WidgetStore.shared.read().dhikr(on: WidgetStore.day()).map {
      DhikrEntity(id: $0.id, title: $0.title, arabic: $0.arabic)
    }
  }

  func entities(for identifiers: [Int]) async throws -> [DhikrEntity] {
    let all = try await suggestedEntities()
    // A deleted dhikr stays selected, so that the widget can say so instead of silently showing
    // another one.
    return identifiers.map { id in
      all.first { $0.id == id } ?? DhikrEntity(id: id, title: "–", arabic: nil)
    }
  }

  func defaultResult() async -> DhikrEntity? { try? await suggestedEntities().first }
}

@available(iOS 17.0, *)
struct ChooseDhikrIntent: WidgetConfigurationIntent {
  static let title: LocalizedStringResource = "Choose a dhikr"

  @Parameter(title: "Dhikr")
  var dhikr: DhikrEntity?

  @Parameter(title: "Show the Arabic text", default: true)
  var showArabic: Bool
}

@available(iOS 17.0, *)
struct DhikrProvider: AppIntentTimelineProvider {
  func placeholder(in context: Context) -> DhikrEntry { .sample }

  func snapshot(for configuration: ChooseDhikrIntent, in context: Context) async -> DhikrEntry {
    let state = WidgetStore.shared.read()
    if context.isPreview && state.dhikr(on: WidgetStore.day()).isEmpty { return .sample }
    return DhikrEntry(
      date: Date(), state: state, dhikrId: configuration.dhikr?.id,
      showArabic: configuration.showArabic)
  }

  func timeline(for configuration: ChooseDhikrIntent, in context: Context) async
    -> Timeline<DhikrEntry>
  {
    DhikrEntry.timeline(
      dhikrId: configuration.dhikr?.id, showArabic: configuration.showArabic)
  }
}

@available(iOS 17.0, *)
struct DhikrWidget: Widget {
  static let kind = "DhikrWidget"

  var body: some WidgetConfiguration {
    AppIntentConfiguration(
      kind: Self.kind, intent: ChooseDhikrIntent.self, provider: DhikrProvider()
    ) { DhikrWidgetView(entry: $0) }
    .configurationDisplayName("Dhikr")
    .description("Shows a dhikr with its counts, and counts with one tap.")
    .supportedFamilies([.systemSmall, .systemMedium])
  }
}

// MARK: - iOS 15 and 16: the most recently used dhikr, opened by a tap

struct RecentDhikrProvider: TimelineProvider {
  func placeholder(in context: Context) -> DhikrEntry { .sample }

  func getSnapshot(in context: Context, completion: @escaping (DhikrEntry) -> Void) {
    let state = WidgetStore.shared.read()
    let empty = state.dhikr(on: WidgetStore.day()).isEmpty
    completion(
      context.isPreview && empty
        ? .sample : DhikrEntry(date: Date(), state: state, dhikrId: nil))
  }

  func getTimeline(in context: Context, completion: @escaping (Timeline<DhikrEntry>) -> Void) {
    completion(DhikrEntry.timeline(dhikrId: nil))
  }
}

struct RecentDhikrWidget: Widget {
  var body: some WidgetConfiguration {
    StaticConfiguration(kind: "DhikrWidget", provider: RecentDhikrProvider()) {
      DhikrWidgetView(entry: $0)
    }
    .configurationDisplayName("Dhikr")
    .description("Shows the dhikr you used last. Tap to open it.")
    .supportedFamilies([.systemSmall, .systemMedium])
  }
}
