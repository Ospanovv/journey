import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../widgets/app_network_image.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;
  bool _didNavigate = false;

  void _goToNextScreen() {
    if (!mounted || _didNavigate) {
      return;
    }
    _didNavigate = true;
    Navigator.of(context).pushReplacementNamed('/onboarding');
  }

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 2500), () {
      _goToNextScreen();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.emerald600,
      body: GestureDetector(
        onTap: _goToNextScreen,
        behavior: HitTestBehavior.opaque,
        child: Stack(
          children: <Widget>[
            const Positioned.fill(
              child: Opacity(
                opacity: 0.1,
                child: AppNetworkImage(
                  url:
                      'https://commons.wikimedia.org/wiki/Special:FilePath/Mausoleum_of_Aisha_Bibi_%285551802706%29.jpg',
                ),
              ),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Transform.rotate(
                      angle: 3 * math.pi / 180,
                      child: Container(
                        width: 80,
                        height: 80,
                        margin: const EdgeInsets.only(bottom: 24),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: const <BoxShadow>[
                            BoxShadow(
                              color: Color(0x803B5D4A),
                              blurRadius: 28,
                              offset: Offset(0, 12),
                            ),
                          ],
                        ),
                        child: Transform.rotate(
                          angle: -3 * math.pi / 180,
                          child: const Icon(
                            Icons.explore,
                            color: AppColors.emerald600,
                            size: 40,
                          ),
                        ),
                      ),
                    ),
                    const Text(
                      'Zhambyl\nJourney',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 36,
                        height: 1.08,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.6,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'ТАРАЗ САПАР ЖОСПАРЛАУШЫСЫ',
                      style: TextStyle(
                        color: Color(0xFFCCF7E8),
                        fontSize: 13,
                        letterSpacing: 1,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Positioned(
              bottom: 48,
              left: 0,
              right: 0,
              child: Center(
                child: SizedBox(
                  width: 32,
                  height: 32,
                  child: CircularProgressIndicator(
                    strokeWidth: 4,
                    color: AppColors.white,
                    backgroundColor: Colors.transparent,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
