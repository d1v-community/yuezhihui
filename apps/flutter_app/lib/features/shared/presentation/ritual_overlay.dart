import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Shows a short, self-dismissing celebration for meaningful moments
/// (saving a record, finishing onboarding, ...).
///
/// A ring draws itself, a check mark follows, soft petals bloom outward and
/// the copy rises in. Taps dismiss early. Honors "reduce motion".
Future<void> showRitualOverlay(
  BuildContext context, {
  required String title,
  String? body,
  IconData? icon,
  bool grand = false,
  Duration hold = const Duration(milliseconds: 1500),
}) {
  final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
  return Navigator.of(context, rootNavigator: true).push(
    PageRouteBuilder<void>(
      opaque: false,
      barrierDismissible: true,
      barrierColor: Colors.transparent,
      transitionDuration: Duration(milliseconds: reduceMotion ? 120 : 260),
      reverseTransitionDuration: const Duration(milliseconds: 220),
      pageBuilder: (context, animation, _) => _RitualView(
        title: title,
        body: body,
        icon: icon,
        grand: grand,
        hold: hold,
        reduceMotion: reduceMotion,
        routeAnimation: animation,
      ),
      transitionsBuilder: (context, animation, _, child) =>
          FadeTransition(opacity: animation, child: child),
    ),
  );
}

class _RitualView extends StatefulWidget {
  const _RitualView({
    required this.title,
    required this.body,
    required this.icon,
    required this.grand,
    required this.hold,
    required this.reduceMotion,
    required this.routeAnimation,
  });

  final String title;
  final String? body;
  final IconData? icon;
  final bool grand;
  final Duration hold;
  final bool reduceMotion;
  final Animation<double> routeAnimation;

  @override
  State<_RitualView> createState() => _RitualViewState();
}

class _RitualViewState extends State<_RitualView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _closed = false;

  Duration get _drawDuration => Duration(
    milliseconds: widget.reduceMotion ? 1 : (widget.grand ? 1400 : 1100),
  );

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: _drawDuration);
    _controller.addListener(_maybeHaptic);
    _controller.forward().whenComplete(() async {
      await Future<void>.delayed(widget.hold);
      _close();
    });
    HapticFeedback.lightImpact();
  }

  bool _checkHapticFired = false;

  void _maybeHaptic() {
    if (!_checkHapticFired && _controller.value >= 0.55) {
      _checkHapticFired = true;
      HapticFeedback.mediumImpact();
    }
  }

  void _close() {
    if (_closed || !mounted) return;
    _closed = true;
    Navigator.of(context).maybePop();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final ringSize = widget.grand ? 128.0 : 104.0;
    // Leave a comfortable gutter on narrow phones, cap the width on wide ones
    // so long translations wrap into balanced lines.
    final cardWidth = math.min(MediaQuery.sizeOf(context).width - 48, 320.0);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _close,
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: ColoredBox(
          color: const Color(0xFF2D2327).withValues(alpha: 0.22),
          child: Center(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                final t = _controller.value;
                final cardIn = Curves.easeOutBack.transform(
                  _interval(t, 0, 0.35),
                );
                final textIn = Curves.easeOutCubic.transform(
                  _interval(t, 0.45, 0.85),
                );
                return Transform.scale(
                  scale: 0.86 + 0.14 * cardIn,
                  child: Container(
                    width: cardWidth,
                    padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(32),
                      boxShadow: [
                        BoxShadow(
                          color: primary.withValues(alpha: 0.24),
                          blurRadius: 48,
                          offset: const Offset(0, 24),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: ringSize + 64,
                          height: ringSize + 52,
                          child: CustomPaint(
                            painter: _RitualPainter(
                              progress: t,
                              color: primary,
                              accent: theme.colorScheme.secondary,
                              petals: widget.grand ? 14 : 10,
                              ringSize: ringSize,
                              drawCheck: widget.icon == null,
                            ),
                            child: widget.icon == null
                                ? null
                                : Center(
                                    child: Opacity(
                                      opacity: _interval(t, 0.45, 0.7),
                                      child: Transform.scale(
                                        scale: Curves.elasticOut.transform(
                                          _interval(t, 0.45, 1),
                                        ),
                                        child: Icon(
                                          widget.icon,
                                          size: ringSize * 0.42,
                                          color: primary,
                                        ),
                                      ),
                                    ),
                                  ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Opacity(
                          opacity: textIn,
                          child: Transform.translate(
                            offset: Offset(0, 14 * (1 - textIn)),
                            child: Column(
                              children: [
                                Text(
                                  widget.title,
                                  textAlign: TextAlign.center,
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    letterSpacing: 0,
                                    height: 1.3,
                                  ),
                                ),
                                if (widget.body != null) ...[
                                  const SizedBox(height: 8),
                                  Text(
                                    widget.body!,
                                    textAlign: TextAlign.center,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      height: 1.6,
                                      color: theme.colorScheme.onSurface
                                          .withValues(alpha: 0.68),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

double _interval(double t, double begin, double end) =>
    ((t - begin) / (end - begin)).clamp(0.0, 1.0);

class _RitualPainter extends CustomPainter {
  _RitualPainter({
    required this.progress,
    required this.color,
    required this.accent,
    required this.petals,
    required this.ringSize,
    required this.drawCheck,
  });

  final double progress;
  final Color color;
  final Color accent;
  final int petals;
  final double ringSize;
  final bool drawCheck;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = ringSize / 2;

    // Soft glow that breathes in with the ring.
    final glow = Curves.easeOut.transform(_interval(progress, 0.1, 0.6));
    canvas.drawCircle(
      center,
      radius * (0.9 + 0.2 * glow),
      Paint()
        ..color = color.withValues(alpha: 0.10 * glow)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 18),
    );

    // Track + sweeping ring.
    final ringRect = Rect.fromCircle(center: center, radius: radius);
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6
        ..color = color.withValues(alpha: 0.10),
    );
    final sweep = Curves.easeInOutCubic.transform(
      _interval(progress, 0.05, 0.55),
    );
    if (sweep > 0) {
      canvas.drawArc(
        ringRect,
        -math.pi / 2,
        2 * math.pi * sweep,
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 6
          ..strokeCap = StrokeCap.round
          ..shader = SweepGradient(
            // Soft tail while drawing; the tail warms to the solid colour as
            // the ring closes so the finished ring has no seam at 12 o'clock.
            colors: [
              Color.lerp(
                accent,
                color,
                Curves.easeOut.transform(_interval(progress, 0.42, 0.62)),
              )!,
              color,
            ],
            transform: const GradientRotation(-math.pi / 2),
          ).createShader(ringRect),
      );
    }

    // Check mark draws after the ring closes.
    if (drawCheck) {
      final checkT = Curves.easeOutCubic.transform(
        _interval(progress, 0.5, 0.78),
      );
      if (checkT > 0) {
        final path = Path()
          ..moveTo(center.dx - radius * 0.34, center.dy + radius * 0.02)
          ..lineTo(center.dx - radius * 0.08, center.dy + radius * 0.28)
          ..lineTo(center.dx + radius * 0.38, center.dy - radius * 0.24);
        final metric = path.computeMetrics().first;
        canvas.drawPath(
          metric.extractPath(0, metric.length * checkT),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 7
            ..strokeCap = StrokeCap.round
            ..strokeJoin = StrokeJoin.round
            ..color = color,
        );
      }
    }

    // A single soft ripple when the ring closes.
    final ripple = _interval(progress, 0.55, 0.95);
    if (ripple > 0 && ripple < 1) {
      final rippleT = Curves.easeOutCubic.transform(ripple);
      canvas.drawCircle(
        center,
        radius + 4 + 22 * rippleT,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2 * (1 - rippleT) + 0.5
          ..color = color.withValues(alpha: 0.28 * (1 - rippleT)),
      );
    }

    // Petals bloom outward once the ring is complete, then fade.
    final bloom = _interval(progress, 0.52, 1);
    if (bloom > 0) {
      final travel = Curves.easeOutCubic.transform(bloom);
      final fade = 1 - Curves.easeIn.transform(bloom);
      for (var i = 0; i < petals; i++) {
        final angle =
            (2 * math.pi / petals) * i -
            math.pi / 2 +
            (i.isEven ? 0.12 : -0.08);
        final distance = radius + 6 + 26 * travel * (i.isEven ? 1 : 0.7);
        final petalCenter =
            center + Offset(math.cos(angle), math.sin(angle)) * distance;
        final petalColor = (i % 3 == 0 ? accent : color).withValues(
          alpha: 0.85 * fade,
        );
        canvas.save();
        canvas.translate(petalCenter.dx, petalCenter.dy);
        canvas.rotate(angle);
        final petalSize = (i.isEven ? 7.0 : 5.0) * (0.6 + 0.4 * travel);
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset.zero,
            width: petalSize * 1.8,
            height: petalSize,
          ),
          Paint()..color = petalColor,
        );
        canvas.restore();
      }
    }
  }

  @override
  bool shouldRepaint(covariant _RitualPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.color != color;
}
