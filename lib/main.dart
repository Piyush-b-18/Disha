import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'services/disha_storage.dart';
import 'state/disha_app_state.dart';
import 'theme/disha_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
    ),
  );
  runApp(const DishaApp());
}

class DishaApp extends StatefulWidget {
  const DishaApp({
    super.key,
    this.startLoggedIn = false,
    this.storage,
  });

  final bool startLoggedIn;
  final DishaStorage? storage;

  @override
  State<DishaApp> createState() => _DishaAppState();
}

class _DishaAppState extends State<DishaApp> {
  late final DishaAppState _appState;

  @override
  void initState() {
    super.initState();
    _appState = DishaAppState(
      startLoggedIn: widget.startLoggedIn,
      storage: widget.storage ?? createDefaultDishaStorage(),
    );
  }

  @override
  void dispose() {
    _appState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Disha',
      debugShowCheckedModeBanner: false,
      theme: DishaTheme.light(),
      home: AnimatedBuilder(
        animation: _appState,
        builder: (context, _) {
          final animate = DishaMotion.shouldAnimate(context);
          return AnimatedSwitcher(
            duration: animate ? DishaMotion.screenTransition : Duration.zero,
            transitionBuilder: (child, animation) {
              if (!animate) return child;
              final slide = Tween<Offset>(
                begin: const Offset(0.04, 0),
                end: Offset.zero,
              ).animate(
                CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
              );
              return FadeTransition(
                opacity: animation,
                child: SlideTransition(position: slide, child: child),
              );
            },
            child: _appState.isLoggedIn
                ? HomeScreen(
                    key: const ValueKey<String>('home'),
                    appState: _appState,
                  )
                : LoginScreen(
                    key: const ValueKey<String>('login'),
                    appState: _appState,
                  ),
          );
        },
      ),
    );
  }
}
