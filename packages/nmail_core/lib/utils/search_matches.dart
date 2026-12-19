import 'dart:ui' show TextRange;

// The mail index is tokenized by SQLite's unicode61: a token starts on a
// letter or a digit and lets combining marks run on inside it.
final _token = RegExp(r'[\p{L}\p{N}][\p{L}\p{N}\u0300-\u036f]*', unicode: true);
final _combiningMark = RegExp(r'[\u0300-\u036f]');

// Left out: scripts where one or two characters make a full word and the next
// one follows without a space, such as Chinese, Japanese and Korean.
final _shortWord = RegExp(
  r'^[\p{Script=Latin}\p{Script=Cyrillic}\p{N}]{1,2}$',
  unicode: true,
);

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
///
/// Stricter than the index on one point: a word of one or two letters stands
/// only for itself once another follows it, or "de" would pick out "demain".
List<TextRange> searchMatches(String text, String query) {
  final terms = [
    for (final term in query.split(RegExp(r'\s+')))
      if (_tokensOf(term) case final tokens when tokens.isNotEmpty) tokens,
  ];
  if (terms.isEmpty) return const [];

  final whole = <String>{};
  final prefixes = <String>{};
  for (final tokens in terms) {
    final last = tokens.removeLast();
    whole.addAll(tokens);
    final isBeingTyped = identical(tokens, terms.last);
    (isBeingTyped || !_shortWord.hasMatch(last) ? prefixes : whole).add(last);
  }

  bool isMatch(String word) =>
      whole.contains(word) || prefixes.any(word.startsWith);

  return [
    for (final match in _token.allMatches(text))
      if (isMatch(_fold(match[0]!)))
        TextRange(start: match.start, end: match.end),
  ];
}
