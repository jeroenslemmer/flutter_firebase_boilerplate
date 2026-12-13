import 'dart:io';

const _checks = <String, List<String>>{
  'analyze': ['flutter', 'analyze', '--no-pub'],
  'tests': ['flutter', 'test', '--no-pub'],
  'translations': ['dart', 'tool/check_translations.dart'],
  'web': [
    'dart',
    'tool/flutter_dev.dart',
    'build',
    'web',
    '--release',
    '--no-pub',
  ],
  'macos': [
    'dart',
    'tool/flutter_dev.dart',
    'build',
    'macos',
    '--debug',
    '--no-pub',
  ],
  'ios': [
    'dart',
    'tool/flutter_dev.dart',
    'build',
    'ios',
    '--simulator',
    '--debug',
    '--no-pub',
  ],
  'android': [
    'dart',
    'tool/flutter_dev.dart',
    'build',
    'apk',
    '--debug',
    '--no-pub',
  ],
};

String _code(String name) => 'AUTO-${name.toUpperCase()}';

void _usage(IOSink output) {
  output.writeln(
    'Gebruik: dart tool/testing/run.dart [all | checks | builds | ${_checks.keys.join(' | ')}] ...',
  );
  output.writeln('Gebruik ook stapcodes, bijvoorbeeld AUTO-IOS.');
  output.writeln('Zonder argumenten draait alles. Logs staan in .test-logs/.');
}

Future<void> main(List<String> args) async {
  if (args.length == 1 && (args.single == '--help' || args.single == '-h')) {
    _usage(stdout);
    return;
  }

  final groups = {
    'all': _checks.keys,
    'checks': _checks.keys.take(3),
    'builds': _checks.keys.skip(3),
  };
  final selected = <String>{};
  for (final name in args.isEmpty ? ['all'] : args) {
    final key = name.toLowerCase().replaceFirst(RegExp(r'^auto-'), '');
    final group = groups[key];
    if (group != null) {
      selected.addAll(group);
    } else if (_checks.containsKey(key)) {
      selected.add(key);
    } else {
      stderr.writeln('Onbekend onderdeel: $name');
      _usage(stderr);
      exitCode = 64;
      return;
    }
  }

  final root = File.fromUri(Platform.script).parent.parent.parent.path;
  final logs = Directory('$root/.test-logs')..createSync(recursive: true);
  final stamp = DateTime.now().toUtc().toIso8601String().replaceAll(':', '-');
  final run = Directory('${logs.path}/').createTempSync('$stamp-');
  stdout.writeln('Logs: ${run.path}');

  final outcomes = <String, String>{};
  final pub = await _run(root, run, 'pub', [
    'flutter',
    'pub',
    'get',
    '--enforce-lockfile',
  ]);
  outcomes['pub'] = pub == 0 ? 'geslaagd' : 'mislukt ($pub)';
  for (final MapEntry(key: name, value: command) in _checks.entries) {
    if (!selected.contains(name)) {
      outcomes[name] = 'overgeslagen';
    } else if (pub != 0) {
      outcomes[name] = 'geblokkeerd door pub';
    } else {
      final result = await _run(root, run, name, command);
      outcomes[name] = result == 0 ? 'geslaagd' : 'mislukt ($result)';
    }
  }

  final summary = outcomes.entries
      .map((result) => '${_code(result.key)}: ${result.value}')
      .join('\n');
  await File('${run.path}/summary.log').writeAsString('$summary\n');
  stdout.writeln('\n$summary');
  exitCode = outcomes.values.any((status) => status.startsWith('mislukt'))
      ? 1
      : 0;
}

Future<int> _run(
  String root,
  Directory logs,
  String name,
  List<String> command,
) async {
  final codeLabel = _code(name);
  stdout.writeln('Bezig: $codeLabel');
  final log = File('${logs.path}/$codeLabel.log').openWrite();
  log.writeln(command.join(' '));
  try {
    final process = await Process.start(
      command.first,
      command.skip(1).toList(),
      workingDirectory: root,
    );
    await Future.wait([
      process.stdout.forEach(log.add),
      process.stderr.forEach(log.add),
    ]);
    final code = await process.exitCode;
    log.writeln('\nExitcode: $code');
    return code;
  } on ProcessException catch (error) {
    log.writeln(error);
    return 127;
  } finally {
    await log.close();
  }
}
