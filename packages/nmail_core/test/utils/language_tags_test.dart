import 'package:flutter_test/flutter_test.dart';
import 'package:nmail_core/utils/language_tags.dart';

void main() {
  group('normalizeLanguageTag', () {
    test('puts each subtag in its canonical case', () {
      expect(normalizeLanguageTag('EN'), 'en');
      expect(normalizeLanguageTag('es-ar'), 'es-AR');
      expect(normalizeLanguageTag('ZH-hant-tw'), 'zh-Hant-TW');
      expect(normalizeLanguageTag('es-419'), 'es-419');
      expect(normalizeLanguageTag('de-CH-1996'), 'de-CH-1996');
      expect(normalizeLanguageTag('FIL'), 'fil');
    });

    test('rejects 3-letter codes that BCP 47 replaces with 2 letters', () {
      expect(normalizeLanguageTag('ger'), isNull);
      expect(normalizeLanguageTag('deu'), isNull);
      expect(normalizeLanguageTag('fre-CA'), isNull);
    });

    test('rejects an unknown language', () {
      expect(normalizeLanguageTag('xx'), isNull);
      expect(normalizeLanguageTag('tlh'), isNull);
    });

    test('accepts the underscore form and surrounding spaces', () {
      expect(normalizeLanguageTag(' pt_BR '), 'pt-BR');
    });

    test('rejects what is not a language tag', () {
      expect(normalizeLanguageTag(''), isNull);
      expect(normalizeLanguageTag('f'), isNull);
      expect(normalizeLanguageTag('French'), isNull);
      expect(normalizeLanguageTag('en-'), isNull);
      expect(normalizeLanguageTag('en US'), isNull);
    });
  });

  group('languageTagName', () {
    test('names a listed tag in its own language', () {
      expect(languageTagName('fr'), 'Français');
      expect(languageTagName('ja'), '日本語');
    });

    test('falls back on the primary language', () {
      expect(languageTagName('es-AR'), 'Español');
      expect(languageTagName('zh-Hant'), '中文');
    });

    test('falls back on English without a native name', () {
      expect(languageTagName('ta'), 'Tamil');
    });

    test('returns null for a language it does not list', () {
      expect(languageTagName('tlh'), isNull);
    });
  });

  group('parseLanguages', () {
    test('keeps the first of each language, whatever its case', () {
      expect(parseLanguages(['en', 'fr', 'EN', 'en', 'fr']), ['en', 'fr']);
    });

    test('drops what is not a string', () {
      expect(parseLanguages(['en', 3, null, 'ja']), ['en', 'ja']);
    });

    test('reads anything but a list as no language', () {
      expect(parseLanguages(null), isEmpty);
      expect(parseLanguages('en'), isEmpty);
    });
  });

  test('every pickable language has a name and is listed once', () {
    expect(pickableLanguages, hasLength(184));
    expect(pickableLanguages.toSet(), hasLength(184));
    for (final tag in pickableLanguages) {
      expect(normalizeLanguageTag(tag), tag);
      expect(languageTagName(tag), isNotNull);
    }
  });
}
