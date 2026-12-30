import Foundation
import Testing

@testable import Runner

struct WidgetStoreTests {
  let today = "2026-12-28"

  func state() -> WidgetState {
    WidgetState(
      snapshotJSON: """
        {"date":"\(today)","language":"en","appearance":"system","labels":{},"counters":[
        {"id":1,"title":"A","total":10,"today":4,"goal":33,"usedAt":1},
        {"id":2,"title":"B","arabic":"ب","total":99999999,"today":0,"usedAt":2}],
        "reading":{"title":"T","detail":"D"}}
        """)
  }

  func store() throws -> WidgetStore {
    let directory = FileManager.default.temporaryDirectory
      .appendingPathComponent(UUID().uuidString)
    try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
    return WidgetStore(directory: directory)
  }

  @Test func addsWaitingCountsToTheSnapshot() {
    var state = state()
    state.count(1, on: today)
    state.count(1, on: today)
    state.count(2, on: today)
    // The most recently used first.
    #expect(state.dhikr(on: today).map(\.id) == [2, 1])
    #expect(state.dhikr(on: today).map(\.total) == [100_000_000, 12])
    #expect(state.dhikr(on: today).last?.today == 6)
    #expect(state.waiting.map(\.count) == [2, 1])
  }

  @Test func aNewDayStartsAtZeroAndKeepsTheTotal() {
    var state = state()
    state.count(1, on: today)
    let next = state.dhikr(on: "2026-12-29").last
    #expect(next?.today == 0)
    #expect(next?.total == 11)
  }

  @Test func countsMadeWhileTheAppRecordsAreKept() {
    var state = state()
    state.count(1, on: today)
    state.seal()
    let applied = Set(state.waiting.map(\.id))
    state.count(1, on: today)
    let shown = state.dhikr(on: today).last?.total
    state.publish(
      state.snapshotJSON!.replacingOccurrences(of: "\"total\":10", with: "\"total\":11"),
      applied: applied)
    #expect(state.waiting.map(\.count) == [1])
    // The number shown does not jump.
    #expect(state.dhikr(on: today).last?.total == shown)
  }

  @Test func doesNotCountADeletedDhikr() {
    var state = state()
    state.count(7, on: today)
    #expect(state.waiting.isEmpty)
    var empty = WidgetState()
    empty.count(1, on: today)
    #expect(empty.waiting.isEmpty)
  }

  @Test func concurrentTapsAreAllStored() async throws {
    let store = try store()
    try store.update { $0 = state() }
    try await withThrowingTaskGroup(of: Void.self) { group in
      for _ in 0..<100 {
        group.addTask { try store.update { $0.count(1, on: today) } }
      }
      try await group.waitForAll()
    }
    // Read again from the file, as after a restart.
    let stored = WidgetStore(directory: store.directory).read()
    #expect(stored.waiting.map(\.count) == [100])
    #expect(try store.update { _ in }.changed == false)
  }

  @Test func writesDaysLikeTheDatabase() {
    var parts = DateComponents(year: 2026, month: 3, day: 5, hour: 23)
    parts.calendar = Calendar(identifier: .gregorian)
    #expect(WidgetStore.day(parts.date!) == "2026-03-05")
  }
}
