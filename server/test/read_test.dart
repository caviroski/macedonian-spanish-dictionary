import 'dart:convert';
import 'dart:io';

import 'package:server/read.dart';
import 'package:test/test.dart';

void main() {
  group('Read', () {
    tearDown(() {
      Read().jsonPath = File('assets/dictionary.json');
    });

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

    test('loads a temporary dictionary file', () async {
      final tempFile = await File(
        '${Directory.systemTemp.path}/dictionary-${DateTime.now().millisecondsSinceEpoch}.json',
      ).create();
      await tempFile.writeAsString(
        '[{"mkd":"Тест","esp":"Prueba"}]',
        encoding: utf8,
      );

      final read = Read();
      read.jsonPath = tempFile;

      try {
        final dictionary = await read.readJsonFile();
        expect(dictionary, [
          {'mkd': 'Тест', 'esp': 'Prueba'},
        ]);
      } finally {
        await tempFile.delete();
      }
    });

    test('throws FormatException for invalid JSON', () async {
      final tempFile = await File(
        '${Directory.systemTemp.path}/invalid-dictionary-${DateTime.now().millisecondsSinceEpoch}.json',
      ).create();
      await tempFile.writeAsString('{invalid', encoding: utf8);

      final read = Read();
      read.jsonPath = tempFile;

      try {
        expect(read.readJsonFile(), throwsA(isA<FormatException>()));
      } finally {
        if (await tempFile.exists()) {
          await tempFile.delete().catchError((error) {});
        }
      }
    });
  });
}
