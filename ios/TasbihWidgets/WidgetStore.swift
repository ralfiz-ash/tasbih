import Foundation

/// The snapshot written by `home_widget_snapshot.dart`.
struct WidgetSnapshot: Decodable {
  struct Counter: Decodable {
    let id: Int
    let title: String
    let arabic: String?
    let total: Int
    let today: Int
    let goal: Int?
    let usedAt: Int
  }

  struct Khatm: Decodable {
    let title: String
    let percent: Int
    let label: String
  }

  struct Reading: Decodable {
    let title: String
    let place: String?
    let detail: String
    let khatm: Khatm?
  }

  let date: String
  let language: String
  let appearance: String
  let labels: [String: String]
  let counters: [Counter]
  let reading: Reading
}

/// Counts of one dhikr on one day that the app has not recorded yet.
struct WaitingCount: Codable, Equatable {
  let id: String
  let counterId: Int
  let date: String
  var count: Int
  /// Handed over to the app. It never changes again, so the app can recognize it by its id.
  var sealed = false
}

/// What a widget shows for one dhikr.
struct DhikrView: Equatable {
  let id: Int
  let title: String
  let arabic: String?
  let total: Int
  let today: Int
  let goal: Int?
}

/// The snapshot published by the app and the counts waiting for it.
///
/// Contains no counting rules: goals, history and undo stay in the app. The waiting counts are only
/// added to the numbers shown until the app has recorded them.
struct WidgetState: Codable, Equatable {
  /// As JSON, so that two snapshots can be compared.
  var snapshotJSON: String?
  var waiting: [WaitingCount] = []

  var snapshot: WidgetSnapshot? {
    snapshotJSON.flatMap { try? JSONDecoder().decode(WidgetSnapshot.self, from: Data($0.utf8)) }
  }

  /// Every dhikr, the most recently used first.
  func dhikr(on today: String) -> [DhikrView] {
    guard let snapshot else { return [] }
    return snapshot.counters.sorted { $0.usedAt > $1.usedAt }.map { counter in
      let added = waiting.filter { $0.counterId == counter.id }
      // The snapshot may be from an earlier day.
      let counted = snapshot.date == today ? counter.today : 0
      return DhikrView(
        id: counter.id,
        title: counter.title,
        arabic: counter.arabic,
        total: counter.total + added.reduce(0) { $0 + $1.count },
        today: counted + added.filter { $0.date == today }.reduce(0) { $0 + $1.count },
        goal: counter.goal
      )
    }
  }

  /// Adds one count on `today`. Does nothing when the dhikr does not exist.
  mutating func count(_ id: Int, on today: String) {
    guard snapshot?.counters.contains(where: { $0.id == id }) == true else { return }
    if let open = waiting.firstIndex(where: {
      $0.counterId == id && $0.date == today && !$0.sealed
    }) {
      waiting[open].count += 1
    } else {
      waiting.append(
        WaitingCount(id: UUID().uuidString, counterId: id, date: today, count: 1))
    }
  }

  mutating func seal() {
    for index in waiting.indices { waiting[index].sealed = true }
  }

  mutating func publish(_ json: String, applied: Set<String>) {
    snapshotJSON = json
    waiting.removeAll { applied.contains($0.id) }
  }
}

/// Storage in the App Group, shared by the app and the widget extension.
///
/// They are two processes, so every change holds a file lock while it reads and writes.
struct WidgetStore {
  static let shared = WidgetStore(
    directory: FileManager.default.containerURL(
      forSecurityApplicationGroupIdentifier: "group.com.ashiq.tasbih"))

  /// Nil when the App Group is missing from the signing profile. Widgets then stay empty.
  let directory: URL?

  func read() -> WidgetState {
    // Written in one step, so reading needs no lock.
    guard let file, let data = try? Data(contentsOf: file) else { return WidgetState() }
    return (try? JSONDecoder().decode(WidgetState.self, from: data)) ?? WidgetState()
  }

  /// Returns the state after `change`, and whether anything changed.
  @discardableResult
  func update(_ change: (inout WidgetState) -> Void) throws -> (state: WidgetState, changed: Bool) {
    guard let directory, let file else { return (WidgetState(), false) }
    let lock = open(directory.appendingPathComponent("home_widget.lock").path, O_CREAT | O_RDWR, 0o600)
    guard lock >= 0 else { throw CocoaError(.fileWriteUnknown) }
    defer { close(lock) }
    guard flock(lock, LOCK_EX) == 0 else { throw CocoaError(.fileLocking) }
    defer { flock(lock, LOCK_UN) }

    let before = read()
    var after = before
    change(&after)
    guard after != before else { return (after, false) }
    try JSONEncoder().encode(after).write(to: file, options: .atomic)
    return (after, true)
  }

  private var file: URL? { directory?.appendingPathComponent("home_widget.json") }

  /// The day on the phone as `YYYY-MM-DD`, always in the Gregorian calendar, as in the database.
  static func day(_ date: Date = Date()) -> String {
    let parts = Calendar(identifier: .gregorian).dateComponents([.year, .month, .day], from: date)
    return String(format: "%04d-%02d-%02d", parts.year!, parts.month!, parts.day!)
  }
}
