import 'package:flutter/material.dart';

import 'package:nmail_core/utils/search_matches.dart';

/// One line of text, with the words a search found picked out.
class SearchMatchText extends StatelessWidget {
  const SearchMatchText(
    this.text, {
    super.key,
    required this.query,
    this.style,
  });

  final String text;

  /// Empty outside a search.
  final String query;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final matches = query.isEmpty
        ? const <TextRange>[]
        : searchMatches(text, query);
    if (matches.isEmpty) {
      return Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: style,
      );
    }

    final colorScheme = Theme.of(context).colorScheme;
    final matchStyle = TextStyle(
      backgroundColor: colorScheme.tertiaryContainer,
      color: colorScheme.onTertiaryContainer,
    );
    final spans = <TextSpan>[];
    var end = 0;
    for (final match in matches) {
      if (match.start > end) {
        spans.add(TextSpan(text: text.substring(end, match.start)));
      }
      spans.add(TextSpan(text: match.textInside(text), style: matchStyle));
      end = match.end;
    }
    if (end < text.length) spans.add(TextSpan(text: text.substring(end)));

    return Text.rich(
      TextSpan(children: spans),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: style,
    );
  }
}
