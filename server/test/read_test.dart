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
  });
}
