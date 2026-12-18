import 'package:flutter/widgets.dart';

/// Scrolls its row into view when the reading pane opens it, which the
/// keyboard can do to a row past the edge of the list.
class RevealsOpenRow extends StatefulWidget {
  const RevealsOpenRow({super.key, required this.isOpen, required this.child});

  final bool isOpen;
  final Widget child;

  @override
  State<RevealsOpenRow> createState() => _RevealsOpenRowState();
}

class _RevealsOpenRowState extends State<RevealsOpenRow> {
  // Not on a row built already open: the user scrolled back to it.
  @override
  void didUpdateWidget(RevealsOpenRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isOpen || !widget.isOpen) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      for (final policy in const [
        ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
        ScrollPositionAlignmentPolicy.keepVisibleAtStart,
      ]) {
        Scrollable.ensureVisible(context, alignmentPolicy: policy);
      }
    });
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
