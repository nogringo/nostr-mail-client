import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:toastification/toastification.dart';

/// Copy and close, at the end of an error toast.
class ErrorToastButtons extends StatefulWidget {
  const ErrorToastButtons({
    super.key,
    required this.error,
    required this.copyLabel,
    required this.closeLabel,
    required this.onClose,
  });

  final String error;
  final String copyLabel;
  final String closeLabel;
  final VoidCallback onClose;

  @override
  State<ErrorToastButtons> createState() => _ErrorToastButtonsState();
}

class _ErrorToastButtonsState extends State<ErrorToastButtons> {
  bool _copied = false;

  void _copy() {
    Clipboard.setData(ClipboardData(text: widget.error));
    setState(() => _copied = true);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _button(
          icon: _copied ? Icons.check : Icons.copy,
          label: widget.copyLabel,
          onPressed: _copy,
        ),
        _button(
          icon: Icons.close,
          label: widget.closeLabel,
          onPressed: widget.onClose,
        ),
      ],
    );
  }

  Widget _button({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return IconButton(
      icon: Icon(icon),
      iconSize: 18,
      color: ToastificationTheme.of(context).toastStyle?.closeIconColor,
      tooltip: label,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints.tightFor(width: 30, height: 30),
      style: IconButton.styleFrom(
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      onPressed: onPressed,
    );
  }
}
