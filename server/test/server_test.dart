import 'dart:convert';

import 'package:shelf/shelf.dart';
import 'package:server/server.dart';
import 'package:server/word_processor.dart';
import 'package:test/test.dart';

void main() {
  group('GET /word/<word>', () {
    final processor = WordProcessor();

    setUp(() {
      processor.read.dictionaryJson = [
        {'mkd': 'Здраво', 'esp': 'Hóla'},
        {'mkd': 'Куќа', 'esp': 'Casa'},
      ];
    });

    test('returns a known translation', () async {
      final handler = createHandler(processor);
      final response = await handler(Request(
        'GET',
        Uri.parse('http://localhost/word/%D0%97%D0%B4%D1%80%D0%B0%D0%B2%D0%BE'),
      ));

      expect(response.statusCode, 200);
      expect(response.headers['access-control-allow-origin'], '*');
      expect(await response.read().transform(utf8.decoder).join(), 'H%C3%B3la');
    });

    test('returns noword for an unknown word', () async {
      final handler = createHandler(processor);
      final response = await handler(
        Request('GET', Uri.parse('http://localhost/word/%D0%9D%D0%B5%D0%BF%D0%BE%D0%B7%D0%BD%D0%B0%D1%82%D0%BE')),
      );

      expect(response.statusCode, 200);
      expect(await response.read().transform(utf8.decoder).join(), 'noword');
    });

    test('handles CORS preflight requests', () async {
      final handler = createHandler(processor);
      final response = await handler(
        Request('OPTIONS', Uri.parse('http://localhost/word/Zdravо')),
      );

      expect(response.statusCode, 200);
      expect(response.headers['access-control-allow-origin'], '*');
      expect(response.headers['content-type'], 'text/html');
    });

    test('returns 404 for an unknown route', () async {
      final handler = createHandler(processor);
      final response = await handler(
        Request('GET', Uri.parse('http://localhost/missing')),
      );

      expect(response.statusCode, 404);
    });
  });
}
