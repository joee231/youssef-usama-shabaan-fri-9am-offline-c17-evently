import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

import '../core/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // In widget tests there is no real native splash. The plugin can throw via
      // platform channels, so we make this call best-effort.
      try {
        FlutterNativeSplash.remove();
      } catch (_) {
        if (kDebugMode) {
          // ignore in tests / non-device environments
        }
      }

      // Keep this screen visible briefly so users actually see the logo.
      await Future<void>.delayed(const Duration(seconds: 2));

      if (!mounted) return;
      Navigator.of(context).pushReplacementNamed(AppRoutes.onboarding);
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: SizedBox.expand(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Center(
                child: Image(
                  image: AssetImage('assets/images/Evently_logo.png'),
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.only(bottom: 24),
              child: Image(
                image: AssetImage('assets/images/route_logo.png'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
