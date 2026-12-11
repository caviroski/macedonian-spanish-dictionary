import 'dart:html';
import 'package:application/input_validator.dart';

void main() {
  querySelector('.translate-button').onClick.listen(onTranslateClick); 
}

void onTranslateClick(MouseEvent event) {
  var wordForTranslation = (querySelector('.word-input') as InputElement).value;
  checkInput(wordForTranslation);
}

void checkInput(String word) {
  var input = querySelector('.translation-display') as InputElement;
  var validationMessage = validateInput(word);
  if (validationMessage == null) {
    getTranslatedWord(word);
  } else {
    input.value = validationMessage;
  }
}

void getTranslatedWord(String word) {
  var httpRequest = HttpRequest();
  httpRequest.open('GET', 'http://localhost:4500/word/$word');
  httpRequest.onLoadEnd.listen((e) => loadEnd(httpRequest));
  httpRequest.send();
}

void loadEnd(HttpRequest httpRequest) {
  var input = querySelector('.translation-display') as InputElement;
  print('DONE ${httpRequest.response}');
  if (httpRequest.response == 'noword') {
    input.value = 'No translation for this word';
  } else {
    var decodeWord = Uri.decodeQueryComponent(httpRequest.response);
    input.value = decodeWord;
  }
}
