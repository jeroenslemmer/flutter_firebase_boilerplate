import 'dart:convert';
import 'dart:io';

import 'generate_build_info.dart';

Future<void> main(List<String> args) async {
  final isBuild = args.firstOrNull == 'build';
  if (isBuild && args.length < 2) {
    stderr.writeln(
      'Usage: dart tool/flutter_dev.dart build <platform> [options]',
    );
    exitCode = 64;
    return;
  }

  final command = isBuild ? args.take(2) : ['run'];
  final options = isBuild ? args.skip(2).toList() : args;
  final separator = options.indexOf('--');
  final flutterOptions = separator == -1
      ? options
      : options.take(separator).toList();
  final trailingArguments = separator == -1
      ? <String>[]
      : options.skip(separator);

  final List<String> defines;
  try {
    defines = buildInfoDefines(flutterOptions, build: isBuild);
  } on FormatException catch (error) {
    stderr.writeln(error.message);
    exitCode = 64;
    return;
  }

  final flutter = await Process.start('flutter', [
    ...command,
    ...flutterOptions,
    ...defines,
    ...trailingArguments,
  ], mode: ProcessStartMode.inheritStdio);

  exitCode = await flutter.exitCode;
  if (exitCode == 0 &&
      isBuild &&
      args[1] == 'web' &&
      flutterOptions.contains('--output=build/preview/web')) {
    final metadata = buildMetadata(defines);
    await File('build/preview/build-info.json')
        .writeAsString(jsonEncode(metadata));
  }
}
