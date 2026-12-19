import 'dart:ui' show TextRange;

// The mail index is tokenized by SQLite's unicode61: a token starts on a
// letter or a digit and lets combining marks run on inside it.
final _token = RegExp(r'[\p{L}\p{N}][\p{L}\p{N}\u0300-\u036f]*', unicode: true);
final _combiningMark = RegExp(r'[\u0300-\u036f]');

const _accented = {
  'a': 'àáâãäåāăą',
  'c': 'çćĉċč',
  'd': 'ď',
  'e': 'èéêëēĕėęě',
  'g': 'ĝğġģ',
  'h': 'ĥ',
  'i': 'ìíîïĩīĭį',
  'j': 'ĵ',
  'k': 'ķ',
  'l': 'ĺļľ',
  'n': 'ñńņň',
  'o': 'òóôõöōŏő',
  'r': 'ŕŗř',
  's': 'śŝşš',
  't': 'ţť',
  'u': 'ùúûüũūŭůűų',
  'w': 'ŵ',
  'y': 'ýÿŷ',
  'z': 'źżž',
};

final _baseLetters = {
  for (final MapEntry(key: base, value: letters) in _accented.entries)
    for (final rune in letters.runes) rune: base.codeUnitAt(0),
};

String _fold(String token) => String.fromCharCodes([
  for (final rune in token.toLowerCase().replaceAll(_combiningMark, '').runes)
    _baseLetters[rune] ?? rune,
]);

List<String> _tokensOf(String text) => [
  for (final match in _token.allMatches(text)) _fold(match[0]!),
];

/// Where [text] holds the words of the search [query], found as the mail
/// index finds them: whole words whatever their case and accents, the last
/// word of each term standing for any word it starts.
List<TextRange> searchMatches(String text, String query) {
  final whole = <String>{};
  final prefixes = <String>{};
  for (final term in query.split(RegExp(r'\s+'))) {
    final tokens = _tokensOf(term);
    if (tokens.isEmpty) continue;
    prefixes.add(tokens.removeLast());
    whole.addAll(tokens);
  }
  if (prefixes.isEmpty) return const [];

  bool isMatch(String word) =>
      whole.contains(word) || prefixes.any(word.startsWith);

  return [
    for (final match in _token.allMatches(text))
      if (isMatch(_fold(match[0]!)))
        TextRange(start: match.start, end: match.end),
  ];
}
