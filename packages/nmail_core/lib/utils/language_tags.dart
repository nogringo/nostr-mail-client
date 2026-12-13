import 'dart:ui' show Locale;

import 'package:collection/collection.dart';

/// Ordered like `language_names.dart`: Latin scripts by native name, then the
/// others by English name.
const _nativeNames = <String, String>{
  'id': 'Bahasa Indonesia',
  'ms': 'Bahasa Melayu',
  'ca': 'Català',
  'cs': 'Čeština',
  'da': 'Dansk',
  'de': 'Deutsch',
  'en': 'English',
  'es': 'Español',
  'eo': 'Esperanto',
  'fil': 'Filipino',
  'fr': 'Français',
  'hr': 'Hrvatski',
  'it': 'Italiano',
  'sw': 'Kiswahili',
  'hu': 'Magyar',
  'nl': 'Nederlands',
  'no': 'Norsk',
  'pl': 'Polski',
  'pt': 'Português',
  'ro': 'Română',
  'sk': 'Slovenčina',
  'fi': 'Suomi',
  'sv': 'Svenska',
  'vi': 'Tiếng Việt',
  'tr': 'Türkçe',
  'ar': 'العربية',
  'bn': 'বাংলা',
  'zh': '中文',
  'el': 'Ελληνικά',
  'he': 'עברית',
  'hi': 'हिन्दी',
  'ja': '日本語',
  'ko': '한국어',
  'fa': 'فارسی',
  'ru': 'Русский',
  'th': 'ไทย',
  'uk': 'Українська',
  'ur': 'اردو',
};

// BCP 47 takes the shortest ISO 639 code, so `ger` or `deu` are not German:
// `de` is. ISO 639-1 and Filipino only, languages with nothing but a 3-letter
// code are left out.
const _englishNames = <String, String>{
  'aa': 'Afar',
  'ab': 'Abkhazian',
  'ae': 'Avestan',
  'af': 'Afrikaans',
  'ak': 'Akan',
  'am': 'Amharic',
  'an': 'Aragonese',
  'ar': 'Arabic',
  'as': 'Assamese',
  'av': 'Avaric',
  'ay': 'Aymara',
  'az': 'Azerbaijani',
  'ba': 'Bashkir',
  'be': 'Belarusian',
  'bg': 'Bulgarian',
  'bi': 'Bislama',
  'bm': 'Bambara',
  'bn': 'Bengali',
  'bo': 'Tibetan',
  'br': 'Breton',
  'bs': 'Bosnian',
  'ca': 'Catalan',
  'ce': 'Chechen',
  'ch': 'Chamorro',
  'co': 'Corsican',
  'cr': 'Cree',
  'cs': 'Czech',
  'cu': 'Church Slavic',
  'cv': 'Chuvash',
  'cy': 'Welsh',
  'da': 'Danish',
  'de': 'German',
  'dv': 'Divehi',
  'dz': 'Dzongkha',
  'ee': 'Ewe',
  'el': 'Greek',
  'en': 'English',
  'eo': 'Esperanto',
  'es': 'Spanish',
  'et': 'Estonian',
  'eu': 'Basque',
  'fa': 'Persian',
  'ff': 'Fulah',
  'fi': 'Finnish',
  'fil': 'Filipino',
  'fj': 'Fijian',
  'fo': 'Faroese',
  'fr': 'French',
  'fy': 'Western Frisian',
  'ga': 'Irish',
  'gd': 'Scottish Gaelic',
  'gl': 'Galician',
  'gn': 'Guarani',
  'gu': 'Gujarati',
  'gv': 'Manx',
  'ha': 'Hausa',
  'he': 'Hebrew',
  'hi': 'Hindi',
  'ho': 'Hiri Motu',
  'hr': 'Croatian',
  'ht': 'Haitian Creole',
  'hu': 'Hungarian',
  'hy': 'Armenian',
  'hz': 'Herero',
  'ia': 'Interlingua',
  'id': 'Indonesian',
  'ie': 'Interlingue',
  'ig': 'Igbo',
  'ii': 'Sichuan Yi',
  'ik': 'Inupiaq',
  'io': 'Ido',
  'is': 'Icelandic',
  'it': 'Italian',
  'iu': 'Inuktitut',
  'ja': 'Japanese',
  'jv': 'Javanese',
  'ka': 'Georgian',
  'kg': 'Kongo',
  'ki': 'Kikuyu',
  'kj': 'Kuanyama',
  'kk': 'Kazakh',
  'kl': 'Kalaallisut',
  'km': 'Khmer',
  'kn': 'Kannada',
  'ko': 'Korean',
  'kr': 'Kanuri',
  'ks': 'Kashmiri',
  'ku': 'Kurdish',
  'kv': 'Komi',
  'kw': 'Cornish',
  'ky': 'Kyrgyz',
  'la': 'Latin',
  'lb': 'Luxembourgish',
  'lg': 'Ganda',
  'li': 'Limburgish',
  'ln': 'Lingala',
  'lo': 'Lao',
  'lt': 'Lithuanian',
  'lu': 'Luba-Katanga',
  'lv': 'Latvian',
  'mg': 'Malagasy',
  'mh': 'Marshallese',
  'mi': 'Maori',
  'mk': 'Macedonian',
  'ml': 'Malayalam',
  'mn': 'Mongolian',
  'mr': 'Marathi',
  'ms': 'Malay',
  'mt': 'Maltese',
  'my': 'Burmese',
  'na': 'Nauru',
  'nb': 'Norwegian Bokmål',
  'nd': 'North Ndebele',
  'ne': 'Nepali',
  'ng': 'Ndonga',
  'nl': 'Dutch',
  'nn': 'Norwegian Nynorsk',
  'no': 'Norwegian',
  'nr': 'South Ndebele',
  'nv': 'Navajo',
  'ny': 'Chichewa',
  'oc': 'Occitan',
  'oj': 'Ojibwa',
  'om': 'Oromo',
  'or': 'Odia',
  'os': 'Ossetian',
  'pa': 'Punjabi',
  'pi': 'Pali',
  'pl': 'Polish',
  'ps': 'Pashto',
  'pt': 'Portuguese',
  'qu': 'Quechua',
  'rm': 'Romansh',
  'rn': 'Kirundi',
  'ro': 'Romanian',
  'ru': 'Russian',
  'rw': 'Kinyarwanda',
  'sa': 'Sanskrit',
  'sc': 'Sardinian',
  'sd': 'Sindhi',
  'se': 'Northern Sami',
  'sg': 'Sango',
  'si': 'Sinhala',
  'sk': 'Slovak',
  'sl': 'Slovenian',
  'sm': 'Samoan',
  'sn': 'Shona',
  'so': 'Somali',
  'sq': 'Albanian',
  'sr': 'Serbian',
  'ss': 'Swati',
  'st': 'Southern Sotho',
  'su': 'Sundanese',
  'sv': 'Swedish',
  'sw': 'Swahili',
  'ta': 'Tamil',
  'te': 'Telugu',
  'tg': 'Tajik',
  'th': 'Thai',
  'ti': 'Tigrinya',
  'tk': 'Turkmen',
  'tl': 'Tagalog',
  'tn': 'Tswana',
  'to': 'Tongan',
  'tr': 'Turkish',
  'ts': 'Tsonga',
  'tt': 'Tatar',
  'tw': 'Twi',
  'ty': 'Tahitian',
  'ug': 'Uyghur',
  'uk': 'Ukrainian',
  'ur': 'Urdu',
  'uz': 'Uzbek',
  've': 'Venda',
  'vi': 'Vietnamese',
  'vo': 'Volapük',
  'wa': 'Walloon',
  'wo': 'Wolof',
  'xh': 'Xhosa',
  'yi': 'Yiddish',
  'yo': 'Yoruba',
  'za': 'Zhuang',
  'zh': 'Chinese',
  'zu': 'Zulu',
};

/// Every language the profile accepts: those with a native name first, then
/// the rest by English name.
final pickableLanguages = [
  ..._nativeNames.keys,
  ..._englishNames.keys
      .whereNot(_nativeNames.containsKey)
      .sortedBy((tag) => _englishNames[tag]!),
];

// Language, script, region and variants of RFC 5646. Extensions, private use
// and grandfathered tags are left out.
final _languageTag = RegExp(
  r'^([a-z]{2,3})(?:-([a-z]{4}))?(?:-([a-z]{2}|\d{3}))?((?:-(?:[a-z\d]{5,8}|\d[a-z\d]{3}))*)$',
  caseSensitive: false,
);

/// [input] in BCP 47 canonical case (`zh-Hant-TW`), or null when it is not a
/// well-formed tag of a language listed here.
String? normalizeLanguageTag(String input) {
  final match = _languageTag.firstMatch(input.trim().replaceAll('_', '-'));
  if (match == null) return null;

  final language = match[1]!.toLowerCase();
  if (!_englishNames.containsKey(language)) return null;

  final script = match[2];
  return [
    language,
    if (script != null)
      script[0].toUpperCase() + script.substring(1).toLowerCase(),
    ?match[3]?.toUpperCase(),
    if (match[4]!.isNotEmpty) match[4]!.substring(1).toLowerCase(),
  ].join('-');
}

/// The tag of [locale] without its region.
String? localeLanguageTag(Locale locale) => normalizeLanguageTag(
  Locale.fromSubtags(
    languageCode: locale.languageCode,
    scriptCode: locale.scriptCode,
  ).toLanguageTag(),
);

String _primaryLanguage(String tag) => tag.split('-').first.toLowerCase();

/// Names of [theirs], or none when one of them is in [mine]: a language in
/// common, whatever its region or script, is enough to write in.
List<String> foreignLanguageNames(
  Iterable<String> theirs,
  Iterable<String> mine,
) {
  final known = theirs.where((tag) => languageTagName(tag) != null);
  final myLanguages = mine.map(_primaryLanguage).toSet();
  if (known.any((tag) => myLanguages.contains(_primaryLanguage(tag)))) {
    return [];
  }
  return known.map((tag) => languageTagName(tag)!).toSet().toList();
}

/// Name of the language of [tag] (`es-AR` gives Español): native when listed,
/// English otherwise.
String? languageTagName(String tag) {
  final language = _primaryLanguage(tag);
  return _nativeNames[language] ?? _englishNames[language];
}

String? englishLanguageName(String tag) => _englishNames[_primaryLanguage(tag)];

/// The tags of a `languages` value, each language once: rows are keyed by tag,
/// so a duplicate from another client would collide.
List<String> parseLanguages(Object? value) {
  if (value is! List) return [];
  final seen = <String>{};
  return value
      .whereType<String>()
      .where((tag) => seen.add(tag.toLowerCase()))
      .toList();
}
