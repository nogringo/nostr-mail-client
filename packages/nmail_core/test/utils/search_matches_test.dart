import 'package:flutter_test/flutter_test.dart';
import 'package:nmail_core/utils/search_matches.dart';

List<String> _found(String text, String query) => [
  for (final range in searchMatches(text, query)) range.textInside(text),
];

void main() {
  group('searchMatches', () {
    test('finds every word of the query, whatever its case', () {
      expect(_found('Mail de test 28/30', 'mail TEST'), ['Mail', 'test']);
    });

    test('takes a word of the query as the start of a longer one', () {
      expect(_found('Testing the tests, attested', 'test'), [
        'Testing',
        'tests',
      ]);
    });

    test('takes a short word as a start only while it is the last one', () {
      expect(_found('Demain, des mails de test', 'de'), [
        'Demain',
        'des',
        'de',
      ]);
      expect(_found('Demain, des mails de test', 'mail de test'), [
        'mails',
        'de',
        'test',
      ]);
      expect(_found('На почте, по наследству', 'на почт'), ['На', 'почте']);
    });

    test('keeps a short word a start in scripts without spaces', () {
      expect(_found('北京会议 明天', '北京 明天'), ['北京会议', '明天']);
      expect(_found('회의를 내일', '회의 내일'), ['회의를', '내일']);
    });

    test('ignores accents on both sides', () {
      expect(_found('Numéro 28, numero 29', 'numero'), ['Numéro', 'numero']);
      expect(_found('Numero 28', 'numéro'), ['Numero']);
      expect(_found('Nume\u0301ro 28', 'numero'), ['Nume\u0301ro']);
    });

    test('splits a term on its punctuation, only the last part a prefix', () {
      expect(_found('alice@example.com wrote to al@exam.co', 'al@exam'), [
        'example',
        'al',
        'exam',
      ]);
    });

    test('finds nothing for a query with no word in it', () {
      expect(searchMatches('Mail de test', ''), isEmpty);
      expect(searchMatches('Mail de test', '  -- '), isEmpty);
    });
  });
}
