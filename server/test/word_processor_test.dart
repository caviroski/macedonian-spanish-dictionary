import 'package:server/word_processor.dart';
import 'package:test/test.dart';

void main() {
  final processor = WordProcessor();

  setUp(() {
    processor.read.dictionaryJson = [
      {'mkd': 'Здраво', 'esp': 'Hóla'},
      {'mkd': 'Куќа', 'esp': 'Casa'},
    ];
  });

  group('WordProcessor', () {
    test('finds an exact Macedonian word in the dictionary', () {
      expect(processor.findWordInDictionary('Здраво'), 'Hóla');
      expect(processor.findWordInDictionary('Куќа'), 'Casa');
    });

    test('returns null for an unknown word', () {
      expect(processor.findWordInDictionary('Непознато'), isNull);
    });

    test('returns encoded translation for a known word', () {
      expect(
        processor.encodeDecodeWord(Uri.encodeQueryComponent('Здраво')),
        'H%C3%B3la',
      );
    });

    test('returns noword for an unknown word', () {
      expect(
        processor.encodeDecodeWord(Uri.encodeQueryComponent('Непознато')),
        'noword',
      );
    });
  });
}
