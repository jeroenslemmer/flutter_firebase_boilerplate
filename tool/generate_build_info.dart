import 'dart:convert';
import 'dart:io';

List<String> buildInfoDefines(
  List<String> options, {
  bool build = false,
  Map<String, String>? environment,
}) {
  final pubspec = File('pubspec.yaml').readAsStringSync();
  final version = RegExp(
    r'^version:\s*([^\s#]+)',
    multiLine: true,
  ).firstMatch(pubspec)!.group(1)!.split('+');
  final buildName = _option(options, '--build-name') ?? version.first;
  final buildNumber = version.elementAtOrNull(1);
  final requestedBuildNumber = _option(options, '--build-number');
  if (requestedBuildNumber != null && requestedBuildNumber != buildNumber) {
    throw const FormatException(
      'Set the shared build number in pubspec.yaml for all platforms.',
    );
  }
  final buildVersion = buildNumber == null
      ? buildName
      : '$buildName+$buildNumber';

  final env = environment ?? Platform.environment;
  final kind =
      env['APP_BUILD_KIND'] ??
      (options.contains('--release') ||
              options.contains('--profile') ||
              (build && !options.contains('--debug'))
          ? 'publication'
          : 'development');
  if (!['development', 'acceptance', 'publication'].contains(kind)) {
    throw const FormatException('Unknown APP_BUILD_KIND');
  }
  final stamp = DateTime.now().toUtc().toIso8601String();
  final result = [
    '--dart-define=APP_BUILD_VERSION=$buildVersion',
    '--dart-define=APP_BUILD_DATE=$stamp',
    '--dart-define=APP_BUILD_KIND=$kind',
  ];
  if (kind == 'publication') return result;
  final commit = _git(['rev-parse', 'HEAD']);
  final dirty = _git(['status', '--porcelain']).isNotEmpty;
  if (kind == 'acceptance') {
    if (dirty) {
      throw const FormatException('Acceptatie vereist een schone werkmap.');
    }
    final remote = _git([
      'config',
      '--get',
      'branch.${_git(['branch', '--show-current'])}.remote',
    ]);
    final ref = _git([
      'config',
      '--get',
      'branch.${_git(['branch', '--show-current'])}.merge',
    ]);
    if (remote == '.' ||
        _git(['ls-remote', '--exit-code', remote, ref]).split('\t').first !=
            commit) {
      throw const FormatException(
        'Acceptatie vereist de gedeelde branchcommit.',
      );
    }
  }
  final issues = _issues(kind);
  final preview = _option(options, '--output') == 'build/preview/web';
  return [
    ...result,
    '--dart-define=APP_BUILD_BRANCH=${_git(['branch', '--show-current'])}',
    '--dart-define=APP_BUILD_COMMIT=$commit',
    '--dart-define=APP_LOCAL=$dirty',
    '--dart-define=APP_WEB_PREVIEW=$preview',
    '--dart-define=APP_ISSUES=${base64Url.encode(utf8.encode(jsonEncode(issues)))}',
  ];
}

List<Map<String, Object>> _issues(String kind) {
  final response = Process.runSync('gh', [
    'api',
    '--paginate',
    'repos/{owner}/{repo}/issues?state=open&per_page=100',
    '--jq',
    '.[] | select(.pull_request == null) | {number,title,body,labels:[.labels[].name]} | @json',
  ]);
  if (response.exitCode != 0) {
    throw const FormatException(
      'Testinformatie ontbreekt. Controleer de GitHub CLI en verbinding.',
    );
  }
  final rows = const LineSplitter()
      .convert(response.stdout as String)
      .map((line) => jsonDecode(line) as Map<String, dynamic>);
  final result = issueSnapshot(rows, acceptance: kind == 'acceptance');
  if (kind == 'acceptance' && result.isEmpty) {
    throw const FormatException('Geen open tests aangeboden voor acceptatie.');
  }
  return result;
}

// Only import the instructions before the matrix, never history or attachments.
Map<String, Object> instructions(String body) {
  final lines = const LineSplitter()
      .convert(body.split('## Teststand').first)
      .map((line) => line.trim())
      .toList();
  final start = lines.indexWhere(
    (line) => const {
      '## Teststappen',
      '## Reproductiestappen',
      '## Onderzoeksstappen',
    }.contains(line),
  );
  if (start < 0) return {};
  final section = lines
      .skip(start + 1)
      .skipWhile((line) => line.isEmpty)
      .toList();
  final header = RegExp(
    r'^\|\s*Stap\s*\|\s*Handeling\s*\|\s*Verwacht resultaat\s*\|$',
  );
  if (section.length < 3 || !header.hasMatch(section.first)) return {};
  final steps = <List<String>>[];
  for (final line in section.skip(2)) {
    if (!line.startsWith('|')) break;
    final cells = line
        .split(RegExp(r'(?<!\\)\|'))
        .map((cell) => cell.trim().replaceAll(r'\|', '|'))
        .toList();
    if (cells.length != 5 ||
        cells.last.isNotEmpty ||
        int.tryParse(cells[1]) == null ||
        cells[2].isEmpty ||
        cells[3].isEmpty) {
      return {};
    }
    steps.add(cells.sublist(1, 4));
  }
  if (steps.isEmpty) return {};
  final setup = lines
      .take(start)
      .where((line) => line.startsWith('**Vooraf**'))
      .firstOrNull;
  return {
    if (setup != null)
      'setup': setup.replaceFirst(RegExp(r'^\*\*Vooraf\*\*\s*[—:-]?\s*'), ''),
    'steps': steps,
  };
}

List<Map<String, Object>> issueSnapshot(
  Iterable<Map<String, dynamic>> issues, {
  required bool acceptance,
}) {
  final result = <Map<String, Object>>[];
  for (final issue in issues) {
    final labels = (issue['labels'] as List).cast<String>();
    if (labels.contains('test:beheer') ||
        !(labels.contains('Te accepteren') ||
            (!acceptance && labels.contains('In ontwikkeling')))) {
      continue;
    }
    final row = <String, Object>{};
    final body = issue['body'] as String? ?? '';
    for (final line in const LineSplitter().convert(body)) {
      final cells = line.split('|').map((s) => s.trim()).toList();
      if (cells.length != 5 ||
          cells.first.isNotEmpty ||
          cells.last.isNotEmpty) {
        continue;
      }
      final platform = cells[1].toLowerCase();
      if (!const ['web', 'macos', 'ios', 'android'].contains(platform)) {
        continue;
      }
      final cell = cells[acceptance ? 3 : 2];
      for (final status in ['⬜', '❌', '🔄']) {
        if (cell.startsWith(status)) row[platform] = status;
      }
    }
    if (row.isEmpty) continue;
    row.addAll(instructions(body));
    row['number'] = issue['number'] as int;
    row['title'] = issue['title'] as String;
    if (labels.contains('test:apple-login')) row['apple'] = true;
    if (labels.contains('test:webpreview')) row['preview'] = true;
    result.add(row);
  }
  result.sort((a, b) => (a['number'] as int).compareTo(b['number'] as int));
  return result;
}

String? _option(List<String> options, String name) {
  for (var index = options.length - 1; index >= 0; index--) {
    final option = options[index];
    if (option.startsWith('$name=')) {
      return option.substring(name.length + 1);
    }
    if (option == name && index + 1 < options.length) {
      return options[index + 1];
    }
  }
  return null;
}

String _git(List<String> args) {
  final result = Process.runSync('git', args);
  final value = result.stdout.toString().trim();
  if (result.exitCode != 0) {
    throw FormatException('Git-controle mislukt: ${args.first}');
  }
  return value;
}

Map<String, String> buildMetadata(List<String> defines) {
  final values = <String, String>{};
  for (final arg in defines) {
    final pair = arg.substring('--dart-define='.length);
    final split = pair.indexOf('=');
    values[pair.substring(0, split)] = pair.substring(split + 1);
  }
  return values;
}
