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
  final issues = _issues(kind, env['APP_TEST_ISSUES']);
  return [
    ...result,
    '--dart-define=APP_BUILD_BRANCH=${_git(['branch', '--show-current'])}',
    '--dart-define=APP_BUILD_COMMIT=$commit',
    '--dart-define=APP_LOCAL=$dirty',
    '--dart-define=APP_ISSUES=${base64Url.encode(utf8.encode(jsonEncode(issues)))}',
  ];
}

List<String> _issues(String kind, String? selection) {
  final ids = <int>{};
  if (selection != null) {
    for (final n in selection.split(',')) {
      ids.add(int.parse(n));
    }
  } else if (kind == 'development') {
    final message = _git(['log', '-1', '--format=%B']);
    ids.addAll(
      RegExp(r'#(\d+)').allMatches(message).map((m) => int.parse(m[1]!)),
    );
  }
  final response = Process.runSync('gh', [
    'issue',
    'list',
    '--state',
    'open',
    '--limit',
    '500',
    '--json',
    'number,title,labels',
  ]);
  if (response.exitCode != 0) {
    if (kind == 'acceptance' || selection != null) {
      throw const FormatException('GitHub Issues niet beschikbaar.');
    }
    stderr.writeln(
      'GitHub offline. Alleen nummers uit de laatste commit beschikbaar.',
    );
    return [for (final n in ids) '#$n'];
  }
  final list = jsonDecode(response.stdout as String) as List;
  if (selection == null) {
    for (final issue in list) {
      if ((issue['labels'] as List).any((l) => l['name'] == 'Te accepteren')) {
        ids.add(issue['number'] as int);
      }
    }
  }
  final titles = {for (final issue in list) issue['number']: issue['title']};
  if (selection != null && !ids.every(titles.containsKey)) {
    throw const FormatException('Onbekend of gesloten testissue.');
  }
  final items = [
    for (final n in ids)
      if (titles.containsKey(n)) '#$n ${titles[n]}',
  ];
  if (kind == 'acceptance' && items.isEmpty) {
    throw const FormatException('Geen testissues voor acceptatie.');
  }
  return items;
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
