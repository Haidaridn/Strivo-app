import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../data/catalog.dart';

class PageFrame extends StatelessWidget {
  final String title;
  final List<Widget> children;
  final List<Widget>? actions;
  const PageFrame({
    super.key,
    required this.title,
    required this.children,
    this.actions,
  });
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title), actions: actions),
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
            children: children,
          ),
        ),
      ),
    ),
  );
}

class SectionTitle extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;
  const SectionTitle(this.title, {super.key, this.onTap});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(0, 22, 0, 12),
    child: Row(
      children: [
        Expanded(
          child: Text(title, style: Theme.of(context).textTheme.titleLarge),
        ),
        if (onTap != null)
          TextButton(onPressed: onTap, child: const Text('Lihat semua')),
      ],
    ),
  );
}

class Surface extends StatelessWidget {
  final Widget child;
  final Color color;
  final EdgeInsets padding;
  const Surface({
    super.key,
    required this.child,
    this.color = S.white,
    this.padding = const EdgeInsets.all(18),
  });
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: padding,
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(S.r),
    ),
    child: child,
  );
}

class EmptyView extends StatelessWidget {
  final String title, message;
  const EmptyView(this.title, this.message, {super.key});
  @override
  Widget build(BuildContext context) => Surface(
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Column(
        children: [
          const Icon(Icons.inbox_outlined, size: 42, color: S.orange),
          const SizedBox(height: 12),
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 6),
          Text(message, textAlign: TextAlign.center),
        ],
      ),
    ),
  );
}

class ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;
  const ErrorView(this.message, {super.key, this.onRetry});
  @override
  Widget build(BuildContext context) => Surface(
    color: S.soft,
    child: Column(
      children: [
        const Icon(Icons.error_outline, color: S.dark, size: 32),
        const SizedBox(height: 8),
        Text(message, textAlign: TextAlign.center),
        if (onRetry != null)
          TextButton(onPressed: onRetry, child: const Text('Coba lagi')),
      ],
    ),
  );
}

class SkeletonLoading extends StatelessWidget {
  const SkeletonLoading({super.key});
  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: .35, end: 1),
    duration: MediaQuery.of(context).disableAnimations
        ? Duration.zero
        : const Duration(milliseconds: 350),
    builder: (context, opacity, _) => Opacity(
      opacity: opacity,
      child: Column(
        children: [
          Container(
            height: 16,
            decoration: BoxDecoration(
              color: S.soft,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          const SizedBox(height: 8),
          FractionallySizedBox(
            widthFactor: .7,
            child: Container(
              height: 16,
              decoration: BoxDecoration(
                color: S.soft,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class ObjectArt extends StatelessWidget {
  final IconData icon;
  final bool dark;
  const ObjectArt(this.icon, {super.key, this.dark = false});
  @override
  Widget build(BuildContext context) => Container(
    height: 132,
    decoration: BoxDecoration(
      color: dark ? S.graphite : S.soft,
      borderRadius: BorderRadius.circular(18),
    ),
    child: Center(child: Icon(icon, size: 72, color: S.orange)),
  );
}

class AthleticIllustration extends StatelessWidget {
  final IconData icon;
  const AthleticIllustration(this.icon, {super.key});
  @override
  Widget build(BuildContext context) => Semantics(
    label: 'Ilustrasi peralatan olahraga',
    child: SizedBox(
      height: 210,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 190,
            height: 190,
            decoration: const BoxDecoration(
              color: S.soft,
              shape: BoxShape.circle,
            ),
          ),
          Transform.translate(
            offset: const Offset(13, 15),
            child: Transform.rotate(
              angle: -.16,
              child: Container(
                width: 126,
                height: 126,
                decoration: BoxDecoration(
                  color: S.graphite,
                  borderRadius: BorderRadius.circular(34),
                ),
              ),
            ),
          ),
          Transform.rotate(
            angle: -.16,
            child: Container(
              width: 126,
              height: 126,
              decoration: BoxDecoration(
                color: S.orange,
                borderRadius: BorderRadius.circular(34),
              ),
              child: Icon(icon, size: 74, color: S.dark),
            ),
          ),
          const Positioned(
            top: 8,
            right: 54,
            child: Icon(Icons.circle_outlined, color: S.orange, size: 20),
          ),
          const Positioned(
            bottom: 12,
            left: 48,
            child: Icon(Icons.circle_outlined, color: S.graphite, size: 14),
          ),
        ],
      ),
    ),
  );
}

class ProgramCard extends StatelessWidget {
  final Program program;
  final VoidCallback onTap;
  const ProgramCard(this.program, {super.key, required this.onTap});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Material(
      color: S.white,
      borderRadius: BorderRadius.circular(S.r),
      child: InkWell(
        borderRadius: BorderRadius.circular(S.r),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  color: S.soft,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(program.icon, color: S.orange, size: 30),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      program.name,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 3),
                    Text('${program.category} • ${program.level}'),
                    Text(
                      program.equipment,
                      style: const TextStyle(fontSize: 12, color: S.graphite),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: S.graphite),
            ],
          ),
        ),
      ),
    ),
  );
}

class DemoLabel extends StatelessWidget {
  const DemoLabel({super.key});
  @override
  Widget build(BuildContext context) => const Surface(
    color: S.soft,
    child: Text(
      'Konten demonstrasi. Program untuk remaja perlu ditinjau sebelum digunakan sebagai panduan nyata. Bergerak sesuai kemampuan dan berhenti bila tidak nyaman.',
      style: TextStyle(fontSize: 12, color: S.graphite),
    ),
  );
}

Future<bool> confirm(
  BuildContext context,
  String title,
  String message,
) async =>
    await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(c, true),
            child: const Text('Ya'),
          ),
        ],
      ),
    ) ??
    false;

void toast(BuildContext context, String message) => ScaffoldMessenger.of(
  context,
).showSnackBar(SnackBar(content: Text(message)));

String dateLabel(DateTime date) => '${date.day}/${date.month}/${date.year}';

class StrivoRoute<T> extends PageRouteBuilder<T> {
  StrivoRoute({required WidgetBuilder builder})
    : super(
        pageBuilder: (context, animation, secondaryAnimation) =>
            builder(context),
        transitionDuration: const Duration(milliseconds: 250),
        reverseTransitionDuration: const Duration(milliseconds: 200),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          if (MediaQuery.of(context).disableAnimations) return child;
          final offset = Tween<Offset>(
            begin: const Offset(0.04, 0),
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOut));
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(position: offset, child: child),
          );
        },
      );
}
