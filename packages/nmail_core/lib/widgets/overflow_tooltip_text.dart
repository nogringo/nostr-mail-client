import 'package:flutter/material.dart';

/// One line of text, with a tooltip giving the whole of it only when it is
/// cut short.
class OverflowTooltipText extends StatelessWidget {
  const OverflowTooltipText(this.text, {super.key, this.style});

  final String text;
  final TextStyle? style;

  bool _isTruncated(BuildContext context, double maxWidth) {
    var effectiveStyle = DefaultTextStyle.of(context).style.merge(style);
    if (MediaQuery.boldTextOf(context)) {
      effectiveStyle = effectiveStyle.merge(
        const TextStyle(fontWeight: FontWeight.bold),
      );
    }
    final painter = TextPainter(
      text: TextSpan(text: text, style: effectiveStyle),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
      locale: Localizations.maybeLocaleOf(context),
      maxLines: 1,
    )..layout(maxWidth: maxWidth);
    final isTruncated = painter.didExceedMaxLines;
    painter.dispose();
    return isTruncated;
  }

  @override
  Widget build(BuildContext context) {
    final label = Text(
      text,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: style,
    );
    return LayoutBuilder(
      builder: (context, constraints) =>
          _isTruncated(context, constraints.maxWidth)
          ? Tooltip(message: text, child: label)
          : label,
    );
  }
}
