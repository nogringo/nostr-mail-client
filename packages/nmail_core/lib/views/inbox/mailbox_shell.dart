import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:nostr_mail/nostr_mail.dart';

import 'package:nmail_core/app/routes/app_routes.dart';
import 'package:nmail_core/controllers/inbox_controller.dart';
import 'package:nmail_core/models/mailbox.dart';
import 'package:nmail_core/services/nostr_mail_service.dart';
import 'package:nmail_core/views/email/email_controller.dart';
import 'package:nmail_core/views/shared/layout_constants.dart';
import 'inbox_view.dart';
import 'widgets/reading_pane_builder.dart';

/// Wraps the navigator of a mailbox's pages. With a reading pane, the list
/// stays on the left and the navigator, down to the open email, takes the
/// rest.
class MailboxShell extends StatefulWidget {
  const MailboxShell({
    super.key,
    required this.mailbox,
    required this.openEmailId,
    required this.child,
  });

  final Mailbox mailbox;
  final String? openEmailId;

  /// The navigator: the list then the open email, or with a reading pane a
  /// placeholder then the open email.
  final Widget child;

  @override
  State<MailboxShell> createState() => _MailboxShellState();
}

class _MailboxShellState extends State<MailboxShell> {
  final _inbox = GetIt.I<InboxController>();
  final _focusNode = FocusNode(debugLabel: 'MailboxShell');
  bool _wasListed = false;

  bool get _isListed =>
      _inbox.emails.any((email) => email.id == widget.openEmailId);

  @override
  void initState() {
    super.initState();
    _wasListed = _isListed;
    _inbox.addListener(_closeEmailThatLeft);
  }

  @override
  void didUpdateWidget(MailboxShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.openEmailId == widget.openEmailId) return;
    _wasListed = _isListed;
    _takeFocus();
  }

  @override
  void dispose() {
    _inbox.removeListener(_closeEmailThatLeft);
    _focusNode.dispose();
    super.dispose();
  }

  bool get _isTyping {
    final focused = FocusManager.instance.primaryFocus?.context;
    return focused?.findAncestorWidgetOfExactType<EditableText>() != null;
  }

  /// A click on a row moves no focus, and one that leaves the search field
  /// drops the focus on the page, above this shell and out of reach of its
  /// keys.
  void _takeFocus() {
    if (_focusNode.context == null || _focusNode.hasFocus || _isTyping) return;
    _focusNode.requestFocus();
  }

  KeyEventResult _onKeyEvent(FocusNode _, KeyEvent event) {
    if (event is KeyUpEvent || _isTyping) return KeyEventResult.ignored;
    final keyboard = HardwareKeyboard.instance;
    if (keyboard.isShiftPressed ||
        keyboard.isControlPressed ||
        keyboard.isMetaPressed ||
        keyboard.isAltPressed) {
      return KeyEventResult.ignored;
    }
    final offset = switch (event.logicalKey) {
      LogicalKeyboardKey.arrowDown => 1,
      LogicalKeyboardKey.arrowUp => -1,
      _ => null,
    };
    if (offset == null) return KeyEventResult.ignored;

    if (widget.openEmailId != null) {
      EmailController.to.openNeighbor(offset);
    } else if (offset > 0 && _inbox.emails.isNotEmpty) {
      context.go(AppRoutes.emailPath(widget.mailbox, _inbox.emails.first.id));
    }
    return KeyEventResult.handled;
  }

  /// The list stays usable beside the open email, so it can delete or move
  /// that email. One a search merely filtered out stays open.
  Future<void> _closeEmailThatLeft() async {
    final id = widget.openEmailId;
    if (id == null) return;
    if (_isListed) {
      _wasListed = true;
      return;
    }
    if (!_wasListed) return;
    _wasListed = false;
    if (!ReadingPaneBuilder.isActive(context, widget.mailbox)) return;

    final mail = GetIt.I<NostrMailService>();
    final summary = mail.hasAccount ? await mail.client.getSummary(id) : null;
    if (!mounted || widget.openEmailId != id) return;
    if (summary != null && _holds(summary)) return;
    context.go(AppRoutes.mailboxPath(widget.mailbox));
  }

  bool _holds(EmailSummary summary) {
    final tag = widget.mailbox.tagParam;
    return tag == null
        ? summary.folder == widget.mailbox.folderParam
        : summary.tags.contains(tag);
  }

  @override
  Widget build(BuildContext context) => ReadingPaneBuilder(
    mailbox: widget.mailbox,
    builder: (context, hasReadingPane) {
      if (!hasReadingPane) return widget.child;

      final theme = Theme.of(context);
      return Focus(
        focusNode: _focusNode,
        autofocus: true,
        onKeyEvent: _onKeyEvent,
        child: Row(
          children: [
            SizedBox(
              width: LayoutConstants.readingPaneListWidth,
              child: InboxView(
                mailbox: widget.mailbox,
                hasReadingPane: true,
                openEmailId: widget.openEmailId,
              ),
            ),
            VerticalDivider(
              width: 1,
              thickness: 1,
              color: theme.colorScheme.outlineVariant,
            ),
            Expanded(
              child: Theme(
                data: theme.copyWith(
                  pageTransitionsTheme: PageTransitionsTheme(
                    builders: {
                      for (final platform in TargetPlatform.values)
                        platform: const _InPlacePageTransitionsBuilder(),
                    },
                  ),
                ),
                child: widget.child,
              ),
            ),
          ],
        ),
      );
    },
  );
}

/// An email swaps into the reading pane without sliding over it.
class _InPlacePageTransitionsBuilder extends PageTransitionsBuilder {
  const _InPlacePageTransitionsBuilder();

  @override
  Duration get transitionDuration => Duration.zero;

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => child;
}
