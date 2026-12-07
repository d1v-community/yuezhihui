import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/session/session_controller.dart';
import '../../../core/storage/app_keys.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/json_utils.dart';
import '../../../l10n/app_localizations.dart';
import '../../../l10n/content/app_content.dart';
import '../../shared/presentation/ritual_overlay.dart';
import '../data/question_bank.dart';
import '../data/visibility.dart';

class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  bool _loading = true;
  bool _submitting = false;
  Map<String, dynamic> _answers = {};
  String? _currentId;
  Map<String, dynamic>? _draft;
  String _search = '';

  @override
  void initState() {
    super.initState();
    Future.microtask(_load);
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    try {
      final result = await ref.read(onboardingApiProvider).start();
      setState(() {
        _answers = result.answers;
        _currentId = result.currentQuestionId;
        _draft = _currentId == null ? null : _initDraft(_currentId!, _answers);
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _loading = false);
    }
  }

  Map<String, dynamic> _initDraft(String id, Map<String, dynamic> answers) {
    final def = questionDef(id);
    final answer = asStringMap(answers[id]);
    switch (def['type']) {
      case 'single':
        return {'kind': 'single', 'value': answer?['value']};
      case 'multi':
        return {
          'kind': 'multi',
          'values': List<String>.from(
            answer?['values'] as List<dynamic>? ?? const [],
          ),
        };
      case 'number':
        return {
          'kind': 'number',
          'value': answer?['value']?.toString() ?? '',
          'meta': asStringMapOrEmpty(answer?['meta']),
        };
      case 'date':
        return {
          'kind': 'date',
          'value': answer?['value']?.toString() ?? '',
          'meta': asStringMapOrEmpty(answer?['meta']),
        };
      case 'text':
        return {
          'kind': 'text',
          'value': answer?['value']?.toString() ?? '',
          'meta': asStringMapOrEmpty(answer?['meta']),
        };
      case 'birth_date_object':
        final value = asStringMapOrEmpty(answer?['value']);
        final yearMonth = value['yearMonth']?.toString() ?? '';
        final parts = yearMonth.split('-');
        return {
          'kind': 'birth_date_object',
          'mode': value['mode']?.toString() ?? 'exact_date',
          'exactDate': value['exactDate']?.toString() ?? todayYmd(),
          'year': parts.isNotEmpty && parts.first.isNotEmpty
              ? parts.first
              : '${DateTime.now().year}',
          'month': parts.length > 1 ? parts[1] : '01',
        };
      default:
        return {'kind': 'single', 'value': null};
    }
  }

  Map<String, dynamic>? _toPayload(String id, Map<String, dynamic> draft) {
    final def = questionDef(id);
    switch (def['type']) {
      case 'single':
        final value = draft['value']?.toString();
        if (value == null || value.isEmpty) return null;
        return {'type': 'single', 'value': value};
      case 'multi':
        final values = List<String>.from(
          draft['values'] as List<dynamic>? ?? const [],
        );
        return {'type': 'multi', 'values': values};
      case 'number':
        final meta = asStringMapOrEmpty(draft['meta']);
        if (meta['unknown'] == true || meta['no_answer'] == true) {
          return {'type': 'number', 'value': null, 'meta': meta};
        }
        final value = num.tryParse(draft['value']?.toString() ?? '');
        if (value == null) return null;
        return {'type': 'number', 'value': value, 'meta': {}};
      case 'date':
        final meta = asStringMapOrEmpty(draft['meta']);
        if (meta['unknown'] == true || meta['no_answer'] == true) {
          return {'type': 'date', 'value': null, 'meta': meta};
        }
        final value = draft['value']?.toString();
        if (value == null || value.isEmpty) return null;
        return {'type': 'date', 'value': value, 'meta': {}};
      case 'text':
        final meta = asStringMapOrEmpty(draft['meta']);
        if (meta['unknown'] == true || meta['no_answer'] == true) {
          return {'type': 'text', 'value': null, 'meta': meta};
        }
        final value = draft['value']?.toString();
        if ((def['required'] == true) &&
            (value == null || value.trim().isEmpty)) {
          return null;
        }
        return {
          'type': 'text',
          'value': value?.trim().isEmpty == true ? null : value?.trim(),
          'meta': {},
        };
      case 'birth_date_object':
        final mode = draft['mode']?.toString() ?? 'exact_date';
        if (mode == 'unknown') {
          return {
            'type': 'object',
            'value': {'mode': 'unknown'},
          };
        }
        if (mode == 'no_answer') {
          return {
            'type': 'object',
            'value': {'mode': 'no_answer'},
          };
        }
        if (mode == 'year_month') {
          return {
            'type': 'object',
            'value': {
              'mode': 'year_month',
              'yearMonth': '${draft['year']}-${draft['month']}',
            },
          };
        }
        return {
          'type': 'object',
          'value': {'mode': 'exact_date', 'exactDate': draft['exactDate']},
        };
      default:
        return null;
    }
  }

  Future<void> _submitCurrent() async {
    final currentId = _currentId;
    final draft = _draft;
    if (currentId == null || draft == null) return;
    final payload = _toPayload(currentId, draft);
    if (payload == null) return;
    setState(() => _submitting = true);
    try {
      final result = await ref
          .read(onboardingApiProvider)
          .answer(questionId: currentId, answer: payload);
      final nextAnswers = {..._answers, currentId: payload};
      setState(() {
        _answers = nextAnswers;
        _currentId = result.nextQuestionId;
        _draft = result.nextQuestionId == null
            ? null
            : _initDraft(result.nextQuestionId!, nextAnswers);
      });
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  Future<void> _goPrev() async {
    final currentId = _currentId;
    if (currentId == null) return;
    final visible = getVisibleQuestionIds(_answers);
    final idx = visible.indexOf(currentId);
    if (idx <= 0) return;
    final prevId = visible[idx - 1];
    setState(() => _submitting = true);
    try {
      final result = await ref.read(onboardingApiProvider).position(prevId);
      final nextId = result.currentQuestionId ?? prevId;
      setState(() {
        _currentId = nextId;
        _draft = _initDraft(nextId, _answers);
      });
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  Future<void> _skipCurrent() async {
    final currentId = _currentId;
    if (currentId == null) return;
    final nextId = getNextVisibleQuestionId(currentId, _answers);
    setState(() => _submitting = true);
    try {
      final result = await ref.read(onboardingApiProvider).position(nextId);
      final actualId = result.currentQuestionId ?? nextId;
      setState(() {
        _currentId = actualId;
        _draft = actualId == null ? null : _initDraft(actualId, _answers);
      });
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  Future<void> _finalize() async {
    setState(() => _submitting = true);
    try {
      final ok = await ref.read(onboardingApiProvider).submit();
      if (!ok) return;
      final storage = await ref.read(appStorageProvider.future);
      await storage.setString(
        AppKeys.onboardingAnchorDate,
        _computeAnchorDate(_answers),
      );
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        await showRitualOverlay(
          context,
          title: l10n.ritualOnboardingTitle,
          body: l10n.ritualOnboardingBody,
          icon: Icons.spa_rounded,
          grand: true,
          hold: const Duration(milliseconds: 1600),
        );
      }
      await ref
          .read(sessionControllerProvider.notifier)
          .markOnboardingCompleted();
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  String _computeAnchorDate(Map<String, dynamic> answers) {
    final answer = asStringMap(answers['D5_last_period_start']);
    final value = answer != null && answer['type'] == 'date'
        ? answer['value']?.toString()
        : null;
    final today = todayYmd();
    final min = addDaysYmd(today, -180);
    return clampYmd(
      (value != null && value.isNotEmpty) ? value : today,
      min,
      today,
    );
  }

  String _formatAnswer(String id) {
    final l10n = AppLocalizations.of(context)!;
    final answer = asStringMap(_answers[id]);
    if (answer == null) return l10n.unknown;
    final type = answer['type'];
    if (type == 'single') {
      final value = answer['value']?.toString();
      final option = questionOptions(id).firstWhere(
        (item) => item['value'] == value,
        orElse: () => <String, dynamic>{},
      );
      final label =
          localizedQuestionOptionLabel(context, id, option) ??
          value ??
          l10n.unknown;
      final parentValue = option['parent'];
      if (parentValue == null) return label;
      final parent = questionOptions(id).firstWhere(
        (item) => item['value'] == parentValue,
        orElse: () => <String, dynamic>{},
      );
      final parentLabel = localizedQuestionOptionLabel(context, id, parent);
      return parentLabel == null ? label : '$parentLabel · $label';
    }
    if (type == 'multi') {
      final values = List<String>.from(
        answer['values'] as List<dynamic>? ?? const [],
      );
      final labels = values
          .map(
            (value) => questionOptions(id).firstWhere(
              (item) => item['value'] == value,
              orElse: () => {'label': value},
            ),
          )
          .map(
            (option) =>
                localizedQuestionOptionLabel(context, id, option) ??
                option['label'],
          )
          .join(', ');
      return labels.isEmpty ? l10n.unknown : labels;
    }
    if (type == 'object') {
      final value = asStringMapOrEmpty(answer['value']);
      switch (value['mode']) {
        case 'unknown':
          return l10n.uncertainOrForgot;
        case 'no_answer':
          return l10n.preferNotToSay;
        case 'year_month':
          return value['yearMonth']?.toString() ?? l10n.unknown;
        default:
          return value['exactDate']?.toString() ?? l10n.unknown;
      }
    }
    if (asStringMapOrEmpty(answer['meta'])['unknown'] == true) {
      return l10n.uncertainOrForgot;
    }
    if (asStringMapOrEmpty(answer['meta'])['no_answer'] == true) {
      return l10n.preferNotToSay;
    }
    return answer['value']?.toString() ?? l10n.unknown;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (_currentId == null) {
      final visibleIds = getVisibleQuestionIds(_answers)
          .where(
            (id) => questionDef(id)['required'] == true || _answers[id] != null,
          )
          .toList();
      return Scaffold(
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(
                l10n.onboardingTitle,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              Text(
                l10n.reviewBeforeSubmit,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      for (final id in visibleIds) ...[
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            localizedQuestionTitle(context, id),
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(_formatAnswer(id)),
                        ),
                        const Divider(height: 24),
                      ],
                      FilledButton(
                        onPressed: _submitting ? null : _finalize,
                        child: Text(l10n.submitAndStart),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    final def = questionDef(_currentId!);
    final visible = getVisibleQuestionIds(_answers);
    final idx = visible.indexOf(_currentId!);
    final ratio = visible.isEmpty
        ? 0.0
        : ((idx < 0 ? 0 : idx + 1) / visible.length);

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              l10n.onboardingTitle,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 12),
            LinearProgressIndicator(value: ratio),
            const SizedBox(height: 8),
            Text(l10n.completedProgress(idx < 0 ? 0 : idx + 1, visible.length)),
            const SizedBox(height: 18),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      localizedQuestionTitle(context, _currentId!),
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    if (def['note'] != null) ...[
                      const SizedBox(height: 8),
                      Text(localizedQuestionNote(context, _currentId!) ?? ''),
                    ],
                    const SizedBox(height: 16),
                    _QuestionEditor(
                      questionId: _currentId!,
                      def: def,
                      draft: _draft!,
                      search: _search,
                      onSearchChanged: (value) =>
                          setState(() => _search = value),
                      onChanged: (next) => setState(() => _draft = next),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        OutlinedButton(
                          onPressed: _submitting || idx <= 0 ? null : _goPrev,
                          child: Text(l10n.previousQuestion),
                        ),
                        const SizedBox(width: 12),
                        OutlinedButton(
                          onPressed: _submitting ? null : _skipCurrent,
                          child: Text(l10n.skip),
                        ),
                        const Spacer(),
                        AbsorbPointer(
                          absorbing: _submitting,
                          child: FilledButton(
                            onPressed: _submitCurrent,
                            style: FilledButton.styleFrom(
                              minimumSize: const Size(148, 52),
                            ),
                            child: _NextButtonContent(submitting: _submitting),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NextButtonContent extends StatelessWidget {
  const _NextButtonContent({required this.submitting});

  final bool submitting;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 220),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      transitionBuilder: (child, animation) {
        final offset = Tween<Offset>(
          begin: const Offset(0, 0.08),
          end: Offset.zero,
        ).animate(animation);
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(position: offset, child: child),
        );
      },
      child: submitting
          ? const _WaveLoadingLabel(key: ValueKey('wave'))
          : Row(
              key: ValueKey('idle'),
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(l10n.nextQuestion),
                const SizedBox(width: 6),
                const Icon(Icons.arrow_forward_rounded, size: 18),
              ],
            ),
    );
  }
}

class _WaveLoadingLabel extends StatefulWidget {
  const _WaveLoadingLabel({super.key});

  @override
  State<_WaveLoadingLabel> createState() => _WaveLoadingLabelState();
}

class _WaveLoadingLabelState extends State<_WaveLoadingLabel>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      key: const ValueKey('submitting'),
      width: 128,
      height: 24,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(999),
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Stack(
              alignment: Alignment.center,
              children: [
                Positioned.fill(
                  child: CustomPaint(
                    painter: _WavePainter(progress: _controller.value),
                  ),
                ),
                child!,
              ],
            );
          },
          child: Text(
            AppLocalizations.of(context)!.submittingShort,
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }
}

class _WavePainter extends CustomPainter {
  const _WavePainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final backPaint = Paint()
      ..shader = LinearGradient(
        colors: [
          Colors.white.withValues(alpha: 0.04),
          Colors.white.withValues(alpha: 0.18),
          Colors.white.withValues(alpha: 0.04),
        ],
      ).createShader(Offset.zero & size);

    final frontPaint = Paint()
      ..shader = LinearGradient(
        colors: [
          Colors.white.withValues(alpha: 0.08),
          Colors.white.withValues(alpha: 0.30),
          Colors.white.withValues(alpha: 0.08),
        ],
      ).createShader(Offset.zero & size);

    _paintWave(
      canvas: canvas,
      size: size,
      baseline: size.height * 0.62,
      amplitude: 2.6,
      wavelength: 42,
      phase: progress * math.pi * 2.4,
      paint: backPaint,
    );
    _paintWave(
      canvas: canvas,
      size: size,
      baseline: size.height * 0.58,
      amplitude: 3.4,
      wavelength: 34,
      phase: progress * math.pi * 3.1 + 0.9,
      paint: frontPaint,
    );
  }

  void _paintWave({
    required Canvas canvas,
    required Size size,
    required double baseline,
    required double amplitude,
    required double wavelength,
    required double phase,
    required Paint paint,
  }) {
    final path = Path()..moveTo(0, size.height);
    for (double x = 0; x <= size.width + 2; x += 2) {
      final y = baseline + math.sin((x / wavelength) + phase) * amplitude;
      path.lineTo(x, y);
    }
    path
      ..lineTo(size.width, size.height)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _WavePainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}

class _QuestionEditor extends StatelessWidget {
  const _QuestionEditor({
    required this.questionId,
    required this.def,
    required this.draft,
    required this.search,
    required this.onSearchChanged,
    required this.onChanged,
  });

  final String questionId;
  final Map<String, dynamic> def;
  final Map<String, dynamic> draft;
  final String search;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<Map<String, dynamic>> onChanged;

  bool get _isTaggy =>
      questionId == 'F1_health_conditions' ||
      questionId == 'G1_bleeding_history_multi';

  bool _isExclusive(String value) {
    return value == 'none' ||
        value == '都没有' ||
        value == 'unknown' ||
        value == '不确定' ||
        value == 'no_answer';
  }

  /// Single choice whose options may have an optional second level
  /// (options carrying `parent`). The stored value is a single string: the
  /// child value when one is picked, otherwise the top-level value.
  Widget _buildTwoLevelSingle(
    BuildContext context,
    List<Map<String, dynamic>> allOptions,
  ) {
    final theme = Theme.of(context);
    final selected = draft['value']?.toString();
    final selectedOption = allOptions.firstWhere(
      (option) => option['value'] == selected,
      orElse: () => <String, dynamic>{},
    );
    final activeTop =
        selectedOption['parent']?.toString() ?? selectedOption['value'];
    final topOptions = allOptions
        .where((option) => option['parent'] == null && option['hidden'] != true)
        .toList();
    final children = allOptions
        .where(
          (option) => option['parent'] != null && option['parent'] == activeTop,
        )
        .toList();
    String label(Map<String, dynamic> option) =>
        localizedQuestionOptionLabel(context, questionId, option) ??
        option['label'].toString();
    final subTitle =
        contentText(context, 'q.$questionId.subTitle') ??
        def['subTitle']?.toString();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final option in topOptions)
              ChoiceChip(
                label: Text(label(option)),
                selected: activeTop == option['value'],
                onSelected: (_) {
                  // Re-tapping the active parent keeps the chosen child.
                  if (activeTop == option['value']) return;
                  onChanged({...draft, 'value': option['value']});
                },
              ),
          ],
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topLeft,
          child: children.isEmpty
              ? const SizedBox(width: double.infinity)
              : Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withValues(alpha: 0.06),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (subTitle != null)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Text(
                              subTitle,
                              style: theme.textTheme.labelLarge,
                            ),
                          ),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final option in children)
                              ChoiceChip(
                                label: Text(label(option)),
                                selected: selected == option['value'],
                                onSelected: (_) => onChanged({
                                  ...draft,
                                  'value': selected == option['value']
                                      ? activeTop
                                      : option['value'],
                                }),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    switch (def['type']) {
      case 'single':
        final allOptions = questionOptions(questionId);
        if (allOptions.any((option) => option['parent'] != null)) {
          return _buildTwoLevelSingle(context, allOptions);
        }
        return Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final option in allOptions)
              if (option['hidden'] != true)
                ChoiceChip(
                  label: Text(
                    localizedQuestionOptionLabel(context, questionId, option) ??
                        option['label'].toString(),
                  ),
                  selected: draft['value'] == option['value'],
                  onSelected: (_) =>
                      onChanged({...draft, 'value': option['value']}),
                ),
          ],
        );
      case 'multi':
        final options = questionOptions(questionId)
            .where(
              (option) =>
                  search.trim().isEmpty ||
                  (localizedQuestionOptionLabel(context, questionId, option) ??
                          option['label'].toString())
                      .toLowerCase()
                      .contains(search.trim().toLowerCase()),
            )
            .toList();
        final values = List<String>.from(
          draft['values'] as List<dynamic>? ?? const [],
        );
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (_isTaggy)
              TextField(
                decoration: InputDecoration(hintText: l10n.searchAndSelect),
                onChanged: onSearchChanged,
              ),
            if (_isTaggy) const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final option in options)
                  FilterChip(
                    label: Text(
                      localizedQuestionOptionLabel(
                            context,
                            questionId,
                            option,
                          ) ??
                          option['label'].toString(),
                    ),
                    selected: values.contains(option['value']),
                    onSelected: (_) {
                      final next = [...values];
                      final value = option['value'].toString();
                      if (_isExclusive(value)) {
                        onChanged({
                          ...draft,
                          'values': [value],
                        });
                        return;
                      }
                      next.removeWhere(_isExclusive);
                      if (next.contains(value)) {
                        next.remove(value);
                      } else {
                        final max = def['maxSelections'] as num?;
                        if (max != null && next.length >= max.toInt()) return;
                        next.add(value);
                      }
                      onChanged({...draft, 'values': next});
                    },
                  ),
              ],
            ),
          ],
        );
      case 'number':
        final meta = asStringMapOrEmpty(draft['meta']);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SyncedTextField(
              syncKey: '$questionId:number',
              value: draft['value']?.toString() ?? '',
              keyboardType: TextInputType.number,
              enabled: !(meta['unknown'] == true || meta['no_answer'] == true),
              onChanged: (value) =>
                  onChanged({...draft, 'value': value, 'meta': {}}),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                if (def['allowUnknown'] == true)
                  ChoiceChip(
                    label: Text(l10n.uncertain),
                    selected: meta['unknown'] == true,
                    onSelected: (_) => onChanged({
                      ...draft,
                      'meta': {'unknown': true},
                    }),
                  ),
                if (def['allowNoAnswer'] == true)
                  ChoiceChip(
                    label: Text(l10n.preferNotToSay),
                    selected: meta['no_answer'] == true,
                    onSelected: (_) => onChanged({
                      ...draft,
                      'meta': {'no_answer': true},
                    }),
                  ),
              ],
            ),
          ],
        );
      case 'date':
        final meta = asStringMapOrEmpty(draft['meta']);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            OutlinedButton(
              onPressed: () async {
                final selected = await showDatePicker(
                  context: context,
                  initialDate: parseYmd(
                    (draft['value']?.toString().isNotEmpty == true)
                        ? draft['value'].toString()
                        : todayYmd(),
                  ),
                  firstDate: DateTime(1900),
                  lastDate: DateTime.now(),
                );
                if (selected == null) return;
                onChanged({
                  ...draft,
                  'value': ymdFromDate(selected),
                  'meta': {},
                });
              },
              child: Text(
                draft['value']?.toString().isNotEmpty == true
                    ? draft['value'].toString()
                    : l10n.selectDate,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                if (def['allowUnknown'] == true)
                  ChoiceChip(
                    label: Text(l10n.uncertain),
                    selected: meta['unknown'] == true,
                    onSelected: (_) => onChanged({
                      ...draft,
                      'meta': {'unknown': true},
                    }),
                  ),
                if (def['allowNoAnswer'] == true)
                  ChoiceChip(
                    label: Text(l10n.preferNotToSay),
                    selected: meta['no_answer'] == true,
                    onSelected: (_) => onChanged({
                      ...draft,
                      'meta': {'no_answer': true},
                    }),
                  ),
              ],
            ),
          ],
        );
      case 'text':
        final meta = asStringMapOrEmpty(draft['meta']);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SyncedTextField(
              syncKey: '$questionId:text',
              value: draft['value']?.toString() ?? '',
              enabled: !(meta['unknown'] == true || meta['no_answer'] == true),
              onChanged: (value) =>
                  onChanged({...draft, 'value': value, 'meta': {}}),
              decoration: InputDecoration(
                hintText: localizedQuestionPlaceholder(context, questionId),
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                if (def['allowUnknown'] == true)
                  ChoiceChip(
                    label: Text(l10n.uncertain),
                    selected: meta['unknown'] == true,
                    onSelected: (_) => onChanged({
                      ...draft,
                      'meta': {'unknown': true},
                    }),
                  ),
                if (def['allowNoAnswer'] == true)
                  ChoiceChip(
                    label: Text(l10n.preferNotToSay),
                    selected: meta['no_answer'] == true,
                    onSelected: (_) => onChanged({
                      ...draft,
                      'meta': {'no_answer': true},
                    }),
                  ),
              ],
            ),
          ],
        );
      case 'birth_date_object':
        final mode = draft['mode']?.toString() ?? 'exact_date';
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              children: [
                ChoiceChip(
                  label: Text(l10n.exactDate),
                  selected: mode == 'exact_date',
                  onSelected: (_) =>
                      onChanged({...draft, 'mode': 'exact_date'}),
                ),
                ChoiceChip(
                  label: Text(l10n.yearMonthOnly),
                  selected: mode == 'year_month',
                  onSelected: (_) =>
                      onChanged({...draft, 'mode': 'year_month'}),
                ),
                ChoiceChip(
                  label: Text(l10n.uncertain),
                  selected: mode == 'unknown',
                  onSelected: (_) => onChanged({...draft, 'mode': 'unknown'}),
                ),
                ChoiceChip(
                  label: Text(l10n.preferNotToSay),
                  selected: mode == 'no_answer',
                  onSelected: (_) => onChanged({...draft, 'mode': 'no_answer'}),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (mode == 'exact_date')
              OutlinedButton(
                onPressed: () async {
                  final selected = await showDatePicker(
                    context: context,
                    initialDate: parseYmd(
                      draft['exactDate']?.toString() ?? todayYmd(),
                    ),
                    firstDate: DateTime(1900),
                    lastDate: DateTime.now(),
                  );
                  if (selected == null) return;
                  onChanged({...draft, 'exactDate': ymdFromDate(selected)});
                },
                child: Text(draft['exactDate']?.toString() ?? l10n.selectDate),
              ),
            if (mode == 'year_month')
              Row(
                children: [
                  Expanded(
                    child: _SyncedTextField(
                      syncKey: '$questionId:year',
                      value: draft['year']?.toString() ?? '',
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(labelText: l10n.year),
                      onChanged: (value) =>
                          onChanged({...draft, 'year': value}),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _SyncedTextField(
                      syncKey: '$questionId:month',
                      value: draft['month']?.toString() ?? '',
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(labelText: l10n.month),
                      onChanged: (value) =>
                          onChanged({...draft, 'month': value.padLeft(2, '0')}),
                    ),
                  ),
                ],
              ),
          ],
        );
      default:
        return const SizedBox.shrink();
    }
  }
}

class _SyncedTextField extends StatefulWidget {
  const _SyncedTextField({
    required this.syncKey,
    required this.value,
    required this.onChanged,
    this.keyboardType,
    this.enabled = true,
    this.decoration,
  });

  final String syncKey;
  final String value;
  final ValueChanged<String> onChanged;
  final TextInputType? keyboardType;
  final bool enabled;
  final InputDecoration? decoration;

  @override
  State<_SyncedTextField> createState() => _SyncedTextFieldState();
}

class _SyncedTextFieldState extends State<_SyncedTextField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value);
  }

  @override
  void didUpdateWidget(covariant _SyncedTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.syncKey != widget.syncKey ||
        _controller.text != widget.value) {
      _controller.value = TextEditingValue(
        text: widget.value,
        selection: TextSelection.collapsed(offset: widget.value.length),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      keyboardType: widget.keyboardType,
      enabled: widget.enabled,
      decoration: widget.decoration,
      onChanged: widget.onChanged,
    );
  }
}
