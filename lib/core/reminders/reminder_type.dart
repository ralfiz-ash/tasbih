/// What a reminder is about.
///
/// Stored by name: never rename a value without a data migration.
enum ReminderType {
  /// Relates to a dhikr counter, or to dhikr in general without an entity.
  dhikr,
  quran,

  /// Relates to a khatm journey.
  khatm,
}
