import 'dart:convert';

typedef TestStep = ({String number, String action, String expected});
typedef TestIssue = ({String title, String setup, List<TestStep> steps});

/// Keep the snapshot independent of the host OS. A connected device's ID
/// does not reliably identify the platform when launching Flutter.
List<TestIssue> testIssuesFor(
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
        (
          title: "${row[platform]} #${row['number']} ${row['title']}",
          setup: (row['setup'] as String?) ?? '',
          steps: <TestStep>[
            for (final step in (row['steps'] as List? ?? const []))
              (
                number: step[0] as String,
                action: step[1] as String,
                expected: step[2] as String,
              ),
          ],
        ),
  ];
}
