import 'package:shelf/shelf.dart' as shelf;

import 'package:server/word_processor.dart';

shelf.Handler createHandler(WordProcessor wordProcessor) {
  final headers = {
    'Access-Control-Allow-Origin': '*',
    'Content-Type': 'text/html',
  };

  shelf.Response cors(shelf.Response response) =>
      response.change(headers: headers);

  shelf.Response handler(shelf.Request request) {
    if (request.method == 'OPTIONS') {
      return cors(shelf.Response.ok(null, headers: headers));
    }

    if (request.method == 'GET' && request.url.pathSegments.length == 2 &&
        request.url.pathSegments.first == 'word') {
      var response =
          wordProcessor.encodeDecodeWord(request.url.pathSegments[1]);
      return cors(shelf.Response.ok('$response'));
    }

    return cors(shelf.Response.notFound('Not found'));
  }

  return const shelf.Pipeline()
      .addMiddleware(shelf.logRequests())
      .addHandler(handler);
}
