import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/session/session_controller.dart';
import '../../../l10n/app_localizations.dart';

/// Feedback type for "suggestion" (matches the feedback type list).
const _suggestionTypeIndex = 2;

/// Opens the "suggest an idea to the developers" bottom sheet.
Future<void> showSuggestionSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    backgroundColor: const Color(0xFFFAF6F2),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (_) => const _SuggestionSheet(),
  );
}

/// Small icon button for app bars that opens [showSuggestionSheet].
class SuggestionIconButton extends StatelessWidget {
  const SuggestionIconButton({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return IconButton(
      tooltip: l10n.suggestEntry,
      onPressed: () => showSuggestionSheet(context),
      icon: const Icon(Icons.lightbulb_outline),
    );
  }
}

class _SuggestionSheet extends ConsumerStatefulWidget {
  const _SuggestionSheet();

  @override
  ConsumerState<_SuggestionSheet> createState() => _SuggestionSheetState();
}

class _SuggestionSheetState extends ConsumerState<_SuggestionSheet> {
  final _content = TextEditingController();
  final _contact = TextEditingController();
  bool _sending = false;
  bool _sent = false;
  String? _error;

  @override
  void dispose() {
    _content.dispose();
    _contact.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;
    final text = _content.text.trim();
    if (text.length < 5) {
      setState(() => _error = l10n.feedbackMinimumHint);
      return;
    }
    setState(() {
      _sending = true;
      _error = null;
    });
    try {
      await ref
          .read(feedbackApiProvider)
          .submit(
            typeIndex: _suggestionTypeIndex,
            content: text,
            contact: _contact.text.trim(),
          );
      if (!mounted) return;
      setState(() => _sent = true);
    } catch (_) {
      if (!mounted) return;
      setState(() => _error = l10n.suggestFailed);
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    const wine = Color(0xFF8C3B4D);

    return Padding(
      padding: EdgeInsets.fromLTRB(
        24,
        0,
        24,
        24 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 280),
        child: _sent
            ? Column(
                key: const ValueKey('sent'),
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 12),
                  const CircleAvatar(
                    radius: 28,
                    backgroundColor: wine,
                    child: Icon(Icons.check, color: Colors.white, size: 28),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    l10n.feedbackSubmitted,
                    style: theme.textTheme.headlineSmall,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.suggestThanks,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(MaterialLocalizations.of(context).closeButtonLabel),
                  ),
                ],
              )
            : Column(
                key: const ValueKey('form'),
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l10n.suggestEntry, style: theme.textTheme.headlineSmall),
                  const SizedBox(height: 8),
                  Text(
                    l10n.suggestBody,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: _content,
                    autofocus: true,
                    minLines: 4,
                    maxLines: 8,
                    maxLength: 2000,
                    textInputAction: TextInputAction.newline,
                    decoration: InputDecoration(
                      hintText: l10n.suggestHint,
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _contact,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: l10n.feedbackContact,
                      hintText: l10n.feedbackContactHint,
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: 12),
                    Text(_error!, style: const TextStyle(color: wine)),
                  ],
                  const SizedBox(height: 20),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: wine,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: _sending ? null : _submit,
                    child: Text(_sending ? l10n.submitting : l10n.suggestSend),
                  ),
                ],
              ),
      ),
    );
  }
}
