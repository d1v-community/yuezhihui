import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/i18n/app_locales.dart';
import '../../../core/i18n/locale_controller.dart';
import '../../../l10n/app_localizations.dart';

enum LanguageSwitcherVariant { compact, tile }

class LanguageSwitcher extends ConsumerWidget {
  const LanguageSwitcher({
    super.key,
    this.variant = LanguageSwitcherVariant.compact,
  });

  final LanguageSwitcherVariant variant;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final tag = ref.watch(
      localeControllerProvider.select(
        (state) => state.locale == null ? null : tagForLocale(state.locale!),
      ),
    );

    return switch (variant) {
      LanguageSwitcherVariant.compact => _CompactLanguageSwitcher(
        tag: tag,
        l10n: l10n,
        onChanged: (value) => _setLocale(ref, value),
      ),
      LanguageSwitcherVariant.tile => _LanguageTile(
        tag: tag,
        l10n: l10n,
        onChanged: (value) => _setLocale(ref, value),
      ),
    };
  }

  void _setLocale(WidgetRef ref, String? tag) {
    ref.read(localeControllerProvider.notifier).setLocale(tag);
  }
}

String _languageLabel(AppLocalizations l10n, String? tag) {
  return appLanguageForTag(tag)?.nativeName ?? l10n.languageSystem;
}

class _LanguageTile extends StatelessWidget {
  const _LanguageTile({
    required this.tag,
    required this.l10n,
    required this.onChanged,
  });

  final String? tag;
  final AppLocalizations l10n;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        alignment: AlignmentDirectional.centerStart,
      ),
      onPressed: () => _openSheet(context),
      child: Row(
        children: [
          Icon(Icons.language_rounded, size: 20, color: colorScheme.primary),
          const SizedBox(width: 10),
          Expanded(child: Text(_languageLabel(l10n, tag))),
          const Icon(Icons.expand_more_rounded),
        ],
      ),
    );
  }

  Future<void> _openSheet(BuildContext context) async {
    final selected = await showModalBottomSheet<_LanguageChoice>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (sheetContext) {
        final height = MediaQuery.sizeOf(sheetContext).height * 0.7;
        return SizedBox(
          height: height,
          child: ListView(
            children: [
              _sheetItem(sheetContext, null, l10n.languageSystem),
              for (final language in appLanguages)
                _sheetItem(sheetContext, language.tag, language.nativeName),
            ],
          ),
        );
      },
    );
    if (selected != null) onChanged(selected.tag);
  }

  Widget _sheetItem(BuildContext context, String? value, String label) {
    final isSelected = value == tag;
    return ListTile(
      title: Text(label),
      trailing: isSelected
          ? Icon(
              Icons.check_rounded,
              color: Theme.of(context).colorScheme.primary,
            )
          : null,
      selected: isSelected,
      onTap: () => Navigator.of(context).pop(_LanguageChoice(value)),
    );
  }
}

class _LanguageChoice {
  const _LanguageChoice(this.tag);

  final String? tag;
}

class _CompactLanguageSwitcher extends StatelessWidget {
  const _CompactLanguageSwitcher({
    required this.tag,
    required this.l10n,
    required this.onChanged,
  });

  final String? tag;
  final AppLocalizations l10n;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      tooltip: l10n.language,
      onSelected: (value) => onChanged(value == 'system' ? null : value),
      itemBuilder: (context) => [
        _item('system', l10n.languageSystem, tag == null),
        for (final language in appLanguages)
          _item(language.tag, language.nativeName, tag == language.tag),
      ],
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.84),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: Colors.white.withValues(alpha: 0.74)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.language_rounded,
                size: 18,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(width: 7),
              Text(
                _label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  PopupMenuItem<String> _item(String value, String label, bool selected) {
    return PopupMenuItem(
      value: value,
      child: Row(
        children: [
          Icon(selected ? Icons.check_rounded : null, size: 18),
          const SizedBox(width: 8),
          Text(label),
        ],
      ),
    );
  }

  String get _label => _languageLabel(l10n, tag);
}
