/// One sitting of counting with a single counter.
class DhikrSession {
  const DhikrSession({
    required this.id,
    required this.counterId,
    required this.startedAt,
    required this.count,
    required this.createdAt,
    this.endedAt,
  });

  final int id;
  final int counterId;
  final DateTime startedAt;

  /// Null while the session is open.
  final DateTime? endedAt;

  final int count;
  final DateTime createdAt;

  Object get _fields => (id, counterId, startedAt, endedAt, count, createdAt);

  @override
  bool operator ==(Object other) =>
      other is DhikrSession && other._fields == _fields;

  @override
  int get hashCode => _fields.hashCode;
}
