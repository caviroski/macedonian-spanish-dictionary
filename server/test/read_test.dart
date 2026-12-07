import 'dart:io';

import 'package:server/read.dart';
import 'package:test/test.dart';

void main() {
  group('Read', () {
    test('loads the dictionary asset', () async {
      final read = Read();

      final dictionary = await read.readJsonFile();

      expect(dictionary, isA<List<dynamic>>());
      expect(dictionary, isNotEmpty);
      expect(dictionary.first['mkd'], 'Здраво');
      expect(dictionary.first['esp'], 'Hóla');
    });

    test('throws an exception if the file is not found', () async {
      final read = Read();
      read.jsonPath = File('assets/missing-dictionary.json');

      expect(
        () async => await read.readJsonFile(),
        throwsA(isA<FileSystemException>()),
      );
    });
  });
}
