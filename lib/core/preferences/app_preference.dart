class AppPreference {
  const AppPreference({
    required this.key,
    required this.value,
    required this.updatedAt,
  });

  final String key;
  final String value;
  final DateTime updatedAt;

  Object get _fields => (key, value, updatedAt);

  @override
  bool operator ==(Object other) =>
      other is AppPreference && other._fields == _fields;

  @override
  int get hashCode => _fields.hashCode;
}
