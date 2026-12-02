import 'package:flutter/material.dart';
import '../core/store.dart';
import '../core/theme.dart';
import '../features/auth.dart';
import '../features/tabs.dart';

class StrivoApp extends StatelessWidget {
  final StrivoStore store;
  const StrivoApp({super.key, required this.store});
  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: store,
    builder: (context, _) => MaterialApp(
      title: 'STRIVO',
      debugShowCheckedModeBanner: false,
      theme: S.theme,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(disableAnimations: store.reducedMotion),
        child: child!,
      ),
      home: EntryFlow(store: store),
    ),
  );
}

class EntryFlow extends StatefulWidget {
  final StrivoStore store;
  const EntryFlow({super.key, required this.store});
  @override
  State<EntryFlow> createState() => _EntryFlowState();
}

class _EntryFlowState extends State<EntryFlow>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller;
  bool splash = true;
  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: widget.store.reducedMotion
          ? Duration.zero
          : const Duration(milliseconds: 1600),
    )..forward();
    Future.delayed(const Duration(milliseconds: 1700), () {
      if (mounted) setState(() => splash = false);
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!splash) {
      if (!widget.store.seenOnboarding) {
        return OnboardingPage(store: widget.store);
      }
      if (!widget.store.loggedIn) return AuthPage(store: widget.store);
      if (!widget.store.setupDone) return SetupPage(store: widget.store);
      return MainTabs(store: widget.store);
    }
    return Scaffold(
      backgroundColor: S.dark,
      body: SafeArea(
        child: Center(
          child: FadeTransition(
            opacity: controller,
            child: ScaleTransition(
              scale: Tween(begin: .82, end: 1.0).animate(
                CurvedAnimation(parent: controller, curve: Curves.easeOut),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.bolt_rounded, size: 80, color: S.orange),
                  const SizedBox(height: 20),
                  const Text(
                    'STRIVO',
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.w800,
                      color: S.white,
                      letterSpacing: 3,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Move. Grow. Thrive.',
                    style: TextStyle(color: S.white),
                  ),
                  const SizedBox(height: 48),
                  SizedBox(
                    width: 90,
                    child: LinearProgressIndicator(
                      value: controller.value,
                      backgroundColor: S.graphite,
                      color: S.orange,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
