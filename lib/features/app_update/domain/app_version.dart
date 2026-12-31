/// Compares versions such as `1.10.0` and `1.9` number by number. Missing
/// numbers count as zero, and anything after the numbers is ignored.
int compareVersions(String a, String b) {
  final left = _numbers(a);
  final right = _numbers(b);
  for (var i = 0; i < left.length || i < right.length; i++) {
    final difference =
        (i < left.length ? left[i] : 0) - (i < right.length ? right[i] : 0);
    if (difference != 0) return difference.sign;
  }
  return 0;
}

List<int> _numbers(String version) {
  final match = RegExp(r'\d+(\.\d+)*').firstMatch(version);
  if (match == null) throw FormatException('Not a version', version);
  return [for (final part in match[0]!.split('.')) int.parse(part)];
}
