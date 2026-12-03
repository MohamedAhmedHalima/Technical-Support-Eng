import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/basic_container_circular_border.dart';
import '../../../../shared/widgets/basic_text.dart';

class TodayPulseCard extends StatelessWidget {
  const TodayPulseCard({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 550),
      curve: Curves.easeOutCubic,
      tween: Tween(begin: 0, end: 1),
      builder: (context, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(
          offset: Offset(0, 12.h * (1 - value)),
          child: child,
        ),
      ),
      child: BasicContainerCircularBorder(
        color: colors.primaryContainer.withValues(alpha: .6),
        borderColor: colors.primary.withValues(alpha: .55),
        radius: AppRadius.large,
        horizontalPadding: 16,
        verticalPadding: 14,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BasicText(
              titleText: 'home.todayPulse',
              type: AppTextType.sectionTitle,
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
            ),
            SizedBox(height: 12.h),
            Row(
              children: [
                const _ProgressRing(),
                Container(
                  width: 1,
                  height: 100.h,
                  color: colors.primary.withValues(alpha: .28),
                ),
                SizedBox(width: 14.w),
                Expanded(
                  child: Column(
                    children: const [
                      _PulseMetric(
                        icon: Icons.location_on_outlined,
                        value: '2',
                        label: 'home.visitsLeft',
                      ),
                      SizedBox(height: 10),
                      _PulseMetric(
                        icon: Icons.warning_amber_rounded,
                        value: '1',
                        label: 'home.urgent',
                        warning: true,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ProgressRing extends StatelessWidget {
  const _ProgressRing();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeOutCubic,
      tween: Tween(begin: 0, end: .33),
      builder: (context, value, _) => SizedBox(
        width: 145.r,
        height: 145.r,
        child: CustomPaint(
          painter: _ProgressRingPainter(
            progress: value,
            color: colors.primary,
            trackColor: colors.primary.withValues(alpha: .16),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                BasicText(
                  titleText: '${(value * 100).round()}%',
                  type: AppTextType.display,
                  fontSize: 34.sp,
                  fontWeight: FontWeight.w700,
                  color: colors.primary,
                ),
                BasicText(
                  titleText: 'home.completedVisits',
                  type: AppTextType.caption,
                  fontSize: 12.sp,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProgressRingPainter extends CustomPainter {
  const _ProgressRingPainter({
    required this.progress,
    required this.color,
    required this.trackColor,
  });

  final double progress;
  final Color color;
  final Color trackColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2 - 9.r;
    final stroke = 14.r;
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = trackColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke,
    );
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      math.pi * 2 * progress,
      false,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _ProgressRingPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.color != color;
}

class _PulseMetric extends StatelessWidget {
  const _PulseMetric({
    required this.icon,
    required this.value,
    required this.label,
    this.warning = false,
  });

  final IconData icon;
  final String value;
  final String label;
  final bool warning;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final color = warning ? Colors.orange.shade700 : colors.primary;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: warning
            ? colors.tertiary.withValues(alpha: .5)
            : colors.surface.withValues(alpha: .42),
        borderRadius: BorderRadius.circular(AppRadius.medium.r),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 22.r),
          SizedBox(width: 9.w),
          BasicText(
            titleText: value,
            type: AppTextType.cardTitle,
            fontSize: 24.sp,
            fontWeight: FontWeight.w700,
          ),
          SizedBox(width: 6.w),
          Expanded(
            child: BasicText(
              titleText: label,
              type: AppTextType.caption,
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (warning) _PulseDot(color: color),
        ],
      ),
    );
  }
}

class _PulseDot extends StatefulWidget {
  const _PulseDot({required this.color});
  final Color color;

  @override
  State<_PulseDot> createState() => _PulseDotState();
}

class _PulseDotState extends State<_PulseDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ScaleTransition(
        scale: Tween(begin: 1.0, end: 1.45).animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
        ),
        child: Container(
          width: 8.r,
          height: 8.r,
          decoration: BoxDecoration(color: widget.color, shape: BoxShape.circle),
        ),
      );
}
