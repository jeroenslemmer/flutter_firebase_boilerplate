import 'dart:convert';

/// Keep the snapshot independent of the host OS. A connected device's ID
/// does not reliably identify the platform when launching Flutter.
List<String> testIssuesFor(
  String snapshot, {
  required String platform,
  required bool appleLogin,
  required bool preview,
}) {
  if (snapshot.isEmpty) return const [];
  final rows = jsonDecode(utf8.decode(base64Url.decode(snapshot))) as List;
  return [
    for (final row in rows)
      if (row[platform] != null &&
          (row['apple'] != true || appleLogin) &&
          (row['preview'] != true || (preview && platform == 'web')))
        "${row[platform]} #${row['number']} ${row['title']}",
  ];
}
