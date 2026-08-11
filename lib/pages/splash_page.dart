import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/dashboard_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    _scaleAnimation = Tween<double>(begin: 0.7, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    _controller.forward();

    _timer = Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            pageBuilder: (_, __, ___) => const DashboardPage(),
            transitionsBuilder: (_, animation, __, child) {
              return FadeTransition(opacity: animation, child: child);
            },
            transitionDuration: const Duration(milliseconds: 600),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEE4D2D), // Shopee Signature Orange
      body: Stack(
        children: [
          Center(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const ShopeeLogoWidget(size: 110),
                    const SizedBox(height: 24),
                    const Text(
                      'shopee',
                      style: TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: -1.0,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 48.0),
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.0,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Colors.white.withOpacity(0.8),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Garansi Shopee | 100% Ori',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white.withOpacity(0.8),
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ShopeeLogoWidget extends StatelessWidget {
  final double size;
  const ShopeeLogoWidget({super.key, this.size = 100.0});

  @override
  Widget build(BuildContext context) {
    double bagWidth = size;
    double bagHeight = size * 0.85;
    double handleHeight = size * 0.35;
    double handleWidth = size * 0.55;

    return SizedBox(
      width: bagWidth,
      height: bagHeight + handleHeight / 2,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Positioned(
            top: 0,
            child: Container(
              width: handleWidth,
              height: handleHeight,
              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.white,
                  width: size * 0.08,
                ),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(handleWidth / 2),
                  topRight: Radius.circular(handleWidth / 2),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            child: Container(
              width: bagWidth,
              height: bagHeight,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(size * 0.12),
              ),
              alignment: Alignment.center,
              child: Padding(
                padding: EdgeInsets.only(top: size * 0.04),
                child: Text(
                  'S',
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: size * 0.55,
                    color: const Color(0xFFEE4D2D),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
