import 'package:application/input_validator.dart';
import 'package:test/test.dart';

void main() {
  group('isWord', () {
    test('accepts ASCII words', () {
      expect(isWord('hello'), isTrue);
      expect(isWord('Hello'), isTrue);
    });

    test('rejects digits, symbols and spaces', () {
      expect(isWord('word1'), isFalse);
      expect(isWord('hello!'), isFalse);
      expect(isWord('two words'), isFalse);
    });
  });

  group('isCyrillicWord', () {
    test('accepts Macedonian Cyrillic words', () {
      expect(isCyrillicWord('Здраво'), isTrue);
      expect(isCyrillicWord('Куќа'), isTrue);
      expect(isCyrillicWord('Ѓорѓи'), isTrue);
    });

    test('rejects Latin and mixed input', () {
      expect(isCyrillicWord('Zdravo'), isFalse);
      expect(isCyrillicWord('Здravo'), isFalse);
    });
  });

  group('validateInput', () {
    test('requires a word', () {
      expect(validateInput(''), 'Please enter word');
    });

    test('accepts Macedonian Cyrillic', () {
      expect(validateInput('Здраво'), isNull);
    });

    test('rejects unsupported punctuation', () {
      expect(validateInput('Здраво!'), 'Only words accepted');
    });

    test('identifies Latin words', () {
      expect(validateInput('hello'), 'Only Macedonian Cyrillic words accepted');
    });
  });
}
