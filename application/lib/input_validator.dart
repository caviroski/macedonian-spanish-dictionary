bool isWord(String word) {
  return RegExp(r'^[a-zA-Z]+$').hasMatch(word);
}

bool isCyrillicWord(String word) {
  return RegExp(r'^[аАбБвВгГдДѓЃеЕжЖзЗѕЅиИјЈкКлЛљЉмМнНњЊоОпПрРсСтТќЌуУфФхХцЦчЧџЏшШ]+$')
      .hasMatch(word);
}

String validateInput(String word) {
  if (word == '') {
    return 'Please enter word';
  }
  if (isCyrillicWord(word)) {
    return null;
  }
  if (!isWord(word)) {
    return 'Only words accepted';
  }
  return 'Only Macedonian Cyrillic words accepted';
}
