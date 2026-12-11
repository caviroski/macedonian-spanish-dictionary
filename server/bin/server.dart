import 'dart:io';

import 'package:args/args.dart';
import 'package:shelf/shelf_io.dart' as io;

import 'package:server/read.dart';
import 'package:server/server.dart';
import 'package:server/word_processor.dart';

const _hostname = 'localhost';

void main(List<String> args) async {
  var parser = ArgParser()..addOption('port', abbr: 'p');
  var result = parser.parse(args);
  var read = Read();
  var wordProcessor = WordProcessor();
  // For Google Cloud Run, we respect the PORT environment variable
  var portStr = result['port'] ?? Platform.environment['PORT'] ?? '4500';
  var port = int.tryParse(portStr);

  await read.readJsonFile().then(
    (db) => print('Data base loaded')
  );

  if (port == null) {
    stdout.writeln('Could not parse port value "$portStr" into a number.');
    // 64: command line usage error
    exitCode = 64;
    return;
  }

  final handler = createHandler(wordProcessor);

  var server = await io.serve(handler, _hostname, port);
  print('Serving at http://${server.address.host}:${server.port}');
}
