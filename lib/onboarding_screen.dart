import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'main_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  static const List<_OnboardingData> _pages = [
    _OnboardingData(
      title: 'Trouvez vos appareils\nelectroniques preferes.',
      subtitle: 'Decouvrez une large gamme d\'ordinateurs,\nd\'accessoires et bien plus encore.',
      centerIcon: Icons.devices,
      accent: Color(0xFF4A67E8),
    ),
    _OnboardingData(
      title: 'Achetez en quelques clics.',
      subtitle: 'Parcourez, choisissez et commandez en toute\nsimplicite.',
      centerIcon: Icons.shopping_bag_outlined,
      accent: Color(0xFF4A67E8),
    ),
    _OnboardingData(
      title: 'Un service client a votre\necoute.',
      subtitle: 'Suivez vos commandes et beneficiez d\'un\nsupport reactif 24/7.',
      centerIcon: Icons.support_agent,
      accent: Color(0xFF4A67E8),
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goNext() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
      );
      return;
    }

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const MainScreen()),
    );
  }

  void _goBack() {
    if (_currentPage == 0) {
      return;
    }

    _pageController.previousPage(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isSmallScreen = MediaQuery.of(context).size.width < 400;
    final logoWidth = isSmallScreen ? 90.0 : 122.0;
    
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F9),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: isSmallScreen ? 12 : 18),
            Image.asset('assets/images/logo.png', width: logoWidth),
            SizedBox(height: isSmallScreen ? 12 : 18),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  final page = _pages[index];
                  final progress = (index + 1) / _pages.length;
                  final isSmall = MediaQuery.of(context).size.width < 400;

                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: isSmall ? 16 : 24),
                    child: Column(
                      children: [
                        const SizedBox(height: 8),
                        _IllustrationRing(
                          progress: progress,
                          step: index + 1,
                          accent: page.accent,
                          icon: page.centerIcon,
                          isSmall: isSmall,
                        ),
                        const SizedBox(height: 22),
                        _DotsIndicator(current: _currentPage),
                        const SizedBox(height: 26),
                        _TextBlock(
                          title: page.title,
                          subtitle: page.subtitle,
                          accent: page.accent,
                        ),
                        const Spacer(flex: 1),
                        SizedBox(height: isSmall ? 8 : 16),
                        Row(
                          children: [
                            Expanded(
                              child: Center(
                                child: TextButton(
                                  onPressed: _goBack,
                                  child: Text(
                                    'Retour',
                                    style: TextStyle(
                                      color: const Color(0xFF676B70),
                                      fontSize: isSmall ? 14 : 20,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: SizedBox(
                                height: isSmall ? 56 : 86,
                                child: DecoratedBox(
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF4A67E8),
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(46),
                                    ),
                                  ),
                                  child: InkWell(
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(46),
                                    ),
                                    onTap: _goNext,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          'Passer',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: isSmall ? 16 : 22,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        SizedBox(width: isSmall ? 8 : 12),
                                        Icon(
                                          Icons.arrow_forward,
                                          color: Colors.white,
                                          size: isSmall ? 22 : 30,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IllustrationRing extends StatelessWidget {
  const _IllustrationRing({
    required this.progress,
    required this.step,
    required this.accent,
    required this.icon,
    required this.isSmall,
  });

  final double progress;
  final int step;
  final Color accent;
  final IconData icon;
  final bool isSmall;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxSize = math.min(constraints.maxWidth, 360.0);
        final size = isSmall ? maxSize * 0.75 : maxSize;

        return SizedBox(
          width: size,
          height: size,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: Size.square(size),
                painter: _RingPainter(
                  progress: progress,
                  accent: accent,
                ),
              ),
              _CenterIllustration(icon: icon, accent: accent),
              Positioned(
                left: 20,
                bottom: 18,
                child: Text(
                  step.toString().padLeft(2, '0'),
                  style: TextStyle(
                    color: accent,
                    fontSize: isSmall ? 20 : 24,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Positioned(
                right: 16,
                bottom: 18,
                child: Text(
                  '03',
                  style: TextStyle(
                    color: const Color(0xFFD1D3D7),
                    fontSize: isSmall ? 20 : 24,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CenterIllustration extends StatelessWidget {
  const _CenterIllustration({required this.icon, required this.accent});

  final IconData icon;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 196,
      height: 196,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 28,
            right: 28,
            child: Icon(
              Icons.star,
              color: accent.withValues(alpha: 0.35),
              size: 24,
            ),
          ),
          Icon(icon, color: accent, size: 94),
          Positioned(
            bottom: 26,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'ESH',
                style: TextStyle(
                  color: accent,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.6,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TextBlock extends StatelessWidget {
  const _TextBlock({
    required this.title,
    required this.subtitle,
    required this.accent,
  });

  final String title;
  final String subtitle;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final isSmall = MediaQuery.of(context).size.width < 400;
    final titleFontSize = isSmall ? 20.0 : 24.0;
    final subtitleFontSize = isSmall ? 14.0 : 18.0;
    
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: EdgeInsets.only(top: isSmall ? 4 : 8),
          width: 6,
          height: isSmall ? 80 : 112,
          decoration: BoxDecoration(
            color: accent,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        SizedBox(width: isSmall ? 12 : 18),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: const Color(0xFF17203A),
                  fontSize: titleFontSize,
                  fontWeight: FontWeight.w700,
                  height: 1.18,
                ),
              ),
              SizedBox(height: isSmall ? 8 : 14),
              Text(
                subtitle,
                style: TextStyle(
                  color: const Color(0xFF6F7381),
                  fontSize: subtitleFontSize,
                  fontWeight: FontWeight.w500,
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DotsIndicator extends StatelessWidget {
  const _DotsIndicator({required this.current});

  final int current;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        final bool isActive = index == current;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: 5),
          width: isActive ? 34 : 14,
          height: 14,
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFF4A67E8) : const Color(0xFFDCDDDF),
            borderRadius: BorderRadius.circular(20),
          ),
        );
      }),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({required this.progress, required this.accent});

  final double progress;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = size.width * 0.012;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width / 2) - (stroke * 1.5);

    final basePaint = Paint()
      ..color = const Color(0xFFE2E3E6)
      ..strokeWidth = stroke
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final progressPaint = Paint()
      ..color = accent
      ..strokeWidth = stroke
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final rect = Rect.fromCircle(center: center, radius: radius);
    final startAngle = -math.pi / 2;

    canvas.drawArc(rect, 0, math.pi * 2, false, basePaint);
    canvas.drawArc(rect, startAngle, math.pi * 2 * progress, false, progressPaint);

    final dotAngle = startAngle + (math.pi * 2 * progress);
    final dotCenter = Offset(
      center.dx + radius * math.cos(dotAngle),
      center.dy + radius * math.sin(dotAngle),
    );

    canvas.drawCircle(dotCenter, stroke * 1.65, Paint()..color = accent);
    canvas.drawCircle(
      Offset(center.dx + radius * 0.62, center.dy - radius * 0.58),
      stroke * 1.2,
      Paint()..color = accent.withValues(alpha: 0.38),
    );
    canvas.drawCircle(
      Offset(center.dx - radius * 0.7, center.dy - radius * 0.28),
      stroke * 1.1,
      Paint()..color = accent,
    );
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.accent != accent;
  }
}

class _OnboardingData {
  const _OnboardingData({
    required this.title,
    required this.subtitle,
    required this.centerIcon,
    required this.accent,
  });

  final String title;
  final String subtitle;
  final IconData centerIcon;
  final Color accent;
}

