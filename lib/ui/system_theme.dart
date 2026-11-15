import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/quest_record.dart';
import '../quest_state.dart';

const ink = Color(0xFF090B10);
const panel = Color(0xFF14171F);
const line = Color(0xFF292D39);
const muted = Color(0xFF9BA2B3);
const accent = Color(0xFFFF4B62);
const paper = Color(0xFFF2F0EA);
const mint = Color(0xFF8AD9B6);

String statName(StatType s) => switch (s) {
  StatType.strength => 'Strength',
  StatType.intelligence => 'Intelligence',
  StatType.agility => 'Agility',
  StatType.vitality => 'Vitality',
  StatType.perception => 'Perception',
};
String statCode(StatType s) => switch (s) {
  StatType.strength => 'STR',
  StatType.intelligence => 'INT',
  StatType.agility => 'AGI',
  StatType.vitality => 'VIT',
  StatType.perception => 'SEN',
};
IconData statIcon(StatType s) => switch (s) {
  StatType.strength => Icons.fitness_center_rounded,
  StatType.intelligence => Icons.auto_stories_outlined,
  StatType.agility => Icons.bolt_rounded,
  StatType.vitality => Icons.favorite_border_rounded,
  StatType.perception => Icons.visibility_outlined,
};
Color statColor(StatType s) => switch (s) {
  StatType.strength => accent,
  StatType.intelligence => const Color(0xFFA99BFF),
  StatType.agility => const Color(0xFFFFCF87),
  StatType.vitality => mint,
  StatType.perception => const Color(0xFF8BC7FF),
};

bool motionEnabled(BuildContext context) =>
    context.read<QuestState>().system.animationsEnabled &&
    !MediaQuery.disableAnimationsOf(context);

Duration motionDuration(BuildContext context, [int ms = 300]) =>
    context.watch<QuestState>().system.animationsEnabled &&
        !MediaQuery.disableAnimationsOf(context)
    ? Duration(milliseconds: ms)
    : Duration.zero;

ThemeData systemTheme(bool animations) {
  final base = ThemeData(
    fontFamily: 'Roboto',
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: ink,
    colorScheme: const ColorScheme.dark(
      primary: accent,
      secondary: mint,
      surface: panel,
      onSurface: paper,
      onPrimary: Colors.white,
      outline: line,
    ),
    splashFactory: animations
        ? InkSparkle.splashFactory
        : NoSplash.splashFactory,
  );
  return base.copyWith(
    navigationBarTheme: NavigationBarThemeData(
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(
          color: states.contains(WidgetState.selected) ? accent : muted,
        ),
      ),
      labelTextStyle: WidgetStateProperty.resolveWith(
        (states) => TextStyle(
          fontFamily: 'Roboto',
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: states.contains(WidgetState.selected) ? paper : muted,
        ),
      ),
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? accent.withValues(alpha: .13)
              : Colors.transparent,
        ),
        foregroundColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? accent : muted,
        ),
      ),
    ),
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.android: _SystemPageTransition(),
        TargetPlatform.iOS: _SystemPageTransition(),
        TargetPlatform.windows: _SystemPageTransition(),
        TargetPlatform.macOS: _SystemPageTransition(),
        TargetPlatform.linux: _SystemPageTransition(),
      },
    ),
    textTheme: base.textTheme.apply(bodyColor: paper, displayColor: paper),
    appBarTheme: const AppBarTheme(
      backgroundColor: ink,
      foregroundColor: paper,
      elevation: 0,
    ),
    dividerTheme: const DividerThemeData(color: line),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: ink,
      contentPadding: const EdgeInsets.all(16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: line),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: line),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: accent),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(48, 52),
        textStyle: const TextStyle(
          fontFamily: 'Roboto',
          fontWeight: FontWeight.w700,
          letterSpacing: .5,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(48, 48),
        foregroundColor: paper,
        side: const BorderSide(color: line),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    snackBarTheme: const SnackBarThemeData(
      backgroundColor: Color(0xFF303541),
      contentTextStyle: TextStyle(color: paper),
      behavior: SnackBarBehavior.floating,
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: panel,
      showDragHandle: true,
    ),
  );
}

class _SystemPageTransition extends PageTransitionsBuilder {
  const _SystemPageTransition();
  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(begin: const Offset(0, .025), end: Offset.zero)
            .animate(
              CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
            ),
        child: child,
      ),
    );
  }
}

class Eyebrow extends StatelessWidget {
  const Eyebrow(this.text, {super.key, this.color = muted});
  final String text;
  final Color color;
  @override
  Widget build(BuildContext context) => Text(
    text.toUpperCase(),
    style: TextStyle(
      color: color,
      fontSize: 10,
      fontWeight: FontWeight.w700,
      letterSpacing: 2,
    ),
  );
}

class SystemPanel extends StatelessWidget {
  const SystemPanel({
    super.key,
    required this.child,
    this.color = panel,
    this.padding = 20,
  });
  final Widget child;
  final Color color;
  final double padding;
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: EdgeInsets.all(padding),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: line),
    ),
    child: Material(type: MaterialType.transparency, child: child),
  );
}

class ScreenBody extends StatelessWidget {
  const ScreenBody({super.key, required this.children});
  final List<Widget> children;
  @override
  Widget build(BuildContext context) => ListView.builder(
    padding: const EdgeInsets.fromLTRB(22, 12, 22, 32),
    itemCount: children.length,
    itemBuilder: (context, index) => Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 760),
        child: SizedBox(width: double.infinity, child: children[index]),
      ),
    ),
  );
}

class PageHeading extends StatelessWidget {
  const PageHeading(
    this.kicker,
    this.title,
    this.subtitle, {
    super.key,
    this.trailing,
  });
  final String kicker, title, subtitle;
  final Widget? trailing;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 26),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Eyebrow(kicker, color: accent),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -1.4,
                ),
              ),
            ),
            ?trailing,
          ],
        ),
        const SizedBox(height: 8),
        Text(subtitle, style: const TextStyle(color: muted, height: 1.5)),
      ],
    ),
  );
}

class SectionHeading extends StatelessWidget {
  const SectionHeading(this.title, {super.key, this.trailing});
  final String title;
  final Widget? trailing;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 26, bottom: 14),
    child: LayoutBuilder(
      builder: (context, constraints) {
        final label = Text(
          title,
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
        );
        if (constraints.maxWidth < 330 ||
            MediaQuery.textScalerOf(context).scale(17) > 22) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              label,
              if (trailing != null) ...[const SizedBox(height: 8), trailing!],
            ],
          );
        }
        return Row(
          children: [
            Expanded(child: label),
            ?trailing,
          ],
        );
      },
    ),
  );
}

class ProgressTrack extends StatelessWidget {
  const ProgressTrack(
    this.value, {
    super.key,
    this.color = accent,
    this.height = 5,
  });
  final double value, height;
  final Color color;
  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    duration: motionDuration(context, 550),
    tween: Tween(begin: 0, end: value.clamp(0, 1)),
    curve: Curves.easeOutCubic,
    builder: (context, progress, _) => ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: LinearProgressIndicator(
        value: progress,
        minHeight: height,
        backgroundColor: line,
        color: color,
        semanticsLabel: 'Progress',
        semanticsValue: '${(progress * 100).round()}',
      ),
    ),
  );
}

class Tag extends StatelessWidget {
  const Tag(this.label, {super.key, this.color = muted});
  final String label;
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
    decoration: BoxDecoration(
      color: color.withValues(alpha: .09),
      borderRadius: BorderRadius.circular(6),
    ),
    child: Text(
      label,
      style: TextStyle(
        color: color,
        fontSize: 10,
        letterSpacing: .7,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}

class EmptyPanel extends StatelessWidget {
  const EmptyPanel(
    this.title,
    this.message, {
    super.key,
    this.icon = Icons.add_task,
    this.action,
  });
  final String title, message;
  final IconData icon;
  final Widget? action;
  @override
  Widget build(BuildContext context) => SystemPanel(
    child: Column(
      children: [
        Icon(icon, color: muted, size: 32),
        const SizedBox(height: 14),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(color: muted, height: 1.5),
        ),
        if (action != null) ...[const SizedBox(height: 16), action!],
      ],
    ),
  );
}

/// Original vector crest: no network assets or large animation dependency.
class GateCrest extends StatelessWidget {
  const GateCrest({super.key, this.size = 150, this.color = accent});
  final double size;
  final Color color;
  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: CustomPaint(size: Size.square(size), painter: _CrestPainter(color)),
  );
}

class _CrestPainter extends CustomPainter {
  _CrestPainter(this.color);
  final Color color;
  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final r = size.width * .44;
    final glow = Paint()
      ..shader = RadialGradient(
        colors: [color.withValues(alpha: .18), color.withValues(alpha: 0)],
      ).createShader(Rect.fromCircle(center: c, radius: r));
    canvas.drawCircle(c, r, glow);
    for (int ring = 0; ring < 3; ring++) {
      final radius = r * (1 - ring * .18);
      final path = Path();
      for (int i = 0; i < 6; i++) {
        final angle = i * math.pi / 3 - math.pi / 2;
        final point = c + Offset(math.cos(angle), math.sin(angle)) * radius;
        if (i == 0) {
          path.moveTo(point.dx, point.dy);
        } else {
          path.lineTo(point.dx, point.dy);
        }
      }
      path.close();
      canvas.drawPath(
        path,
        Paint()
          ..color = color.withValues(alpha: .5 - ring * .12)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1,
      );
    }
    final blade = Path()
      ..moveTo(c.dx, c.dy - r * .65)
      ..lineTo(c.dx + r * .12, c.dy - r * .2)
      ..lineTo(c.dx + r * .06, c.dy + r * .25)
      ..lineTo(c.dx - r * .06, c.dy + r * .25)
      ..lineTo(c.dx - r * .12, c.dy - r * .2)
      ..close();
    canvas.drawPath(blade, Paint()..color = paper);
    final stroke = Paint()
      ..color = color
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      c + Offset(-r * .23, r * .27),
      c + Offset(r * .23, r * .27),
      stroke,
    );
    canvas.drawLine(c + Offset(0, r * .27), c + Offset(0, r * .54), stroke);
  }

  @override
  bool shouldRepaint(_CrestPainter oldDelegate) => color != oldDelegate.color;
}

String readableError(Object error) {
  if (error is StateError) return error.message.toString();
  if (error is ArgumentError) {
    return error.message?.toString() ?? 'Check your input.';
  }
  return 'Unable to save. Your progress has not been discarded. Please retry.';
}

void showSystemMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message), duration: const Duration(seconds: 3)),
    snackBarAnimationStyle: motionEnabled(context)
        ? null
        : AnimationStyle.noAnimation,
  );
}

Future<bool> perform(
  BuildContext context,
  Future<void> Function() action, {
  String? success,
}) async {
  try {
    await action();
    if (context.mounted && success != null) {
      showSystemMessage(context, success);
    }
    return true;
  } catch (e) {
    if (context.mounted) {
      showSystemMessage(context, readableError(e));
    }
    return false;
  }
}

Future<bool> confirmAction(
  BuildContext context,
  String title,
  String message,
  String action,
) async =>
    await showDialog<bool>(
      context: context,
      animationStyle: motionEnabled(context)
          ? null
          : AnimationStyle.noAnimation,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(action),
          ),
        ],
      ),
    ) ??
    false;
