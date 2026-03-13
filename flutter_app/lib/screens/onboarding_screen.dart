import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../widgets/app_network_image.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final PageController _controller;
  int _index = 0;

  final List<_OnboardingStep> _steps = const <_OnboardingStep>[
    _OnboardingStep(
      title: 'Тараздың тарихи інжу-маржандарын ашыңыз',
      description:
          'Көне ескерткіштерді, көркем табиғи бағыттарды және Жамбыл өңірінің бай мәдениетін бір қолданбадан зерттеңіз.',
      imageUrls: <String>[
        'https://commons.wikimedia.org/wiki/Special:FilePath/Mausoleum_of_Aisha_Bibi_%285551802706%29.jpg',
      ],
    ),
    _OnboardingStep(
      title: 'Сапарыңызды ыңғайлы жоспарлаңыз',
      description:
          'Бағыт, қону, тамақ және бюджет жоспарын күн-күнмен құрып, артық шығынсыз саяхаттаңыз.',
      imageUrls: <String>[
        'https://commons.wikimedia.org/wiki/Special:FilePath/Karakhan_Mausoleum.JPG',
      ],
    ),
    _OnboardingStep(
      title: 'Жергілікті кеңеспен сенімді саяхат',
      description:
          'Ұсыныстар, еске салулар және маусымдық кеңестер арқылы сапарыңызды тиімді әрі қауіпсіз етіңіз.',
      imageUrls: <String>[
        'https://commons.wikimedia.org/wiki/Special:FilePath/Tekturmas_%285550974832%29.jpg',
      ],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _controller = PageController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _continue() async {
    if (_index < _steps.length - 1) {
      await _controller.animateToPage(
        _index + 1,
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOut,
      );
      return;
    }

    if (!mounted) {
      return;
    }
    Navigator.of(context).pushReplacementNamed('/login');
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: <Widget>[
          SizedBox(
            height: height * 0.6,
            width: double.infinity,
            child: PageView.builder(
              controller: _controller,
              onPageChanged: (value) => setState(() => _index = value),
              itemCount: _steps.length,
              itemBuilder: (context, pageIndex) {
                final step = _steps[pageIndex];
                return ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(40),
                  ),
                  child: Stack(
                    fit: StackFit.expand,
                    children: <Widget>[
                      AppNetworkImage(urls: step.imageUrls),
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            colors: <Color>[
                              Color(0xCC000000),
                              Color(0x33000000),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 32,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List<Widget>.generate(_steps.length, (i) {
                            final isActive = i == _index;
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                              ),
                              child: Container(
                                width: isActive ? 32 : 8,
                                height: 6,
                                decoration: BoxDecoration(
                                  color: isActive
                                      ? AppColors.white
                                      : const Color(0x80FFFFFF),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                children: <Widget>[
                  const Spacer(),
                  Text(
                    _steps[_index].title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 30,
                      height: 1.2,
                      fontWeight: FontWeight.w700,
                      color: AppColors.gray900,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _steps[_index].description,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 15,
                      height: 1.6,
                      color: AppColors.gray500,
                    ),
                  ),
                  const Spacer(),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: _continue,
                      style: ElevatedButton.styleFrom(
                        elevation: 8,
                        shadowColor: const Color(0x55059669),
                        backgroundColor: AppColors.emerald600,
                        foregroundColor: AppColors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Text(
                        _index == _steps.length - 1 ? 'Бастау' : 'Жалғастыру',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OnboardingStep {
  const _OnboardingStep({
    required this.title,
    required this.description,
    required this.imageUrls,
  });

  final String title;
  final String description;
  final List<String> imageUrls;
}
