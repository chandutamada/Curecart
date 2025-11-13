import 'package:flutter/material.dart';
import 'auth/login_screen.dart';
import '../services/api_service.dart';
import 'customer/onboarding_screen.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Navigate to home screen after 3 seconds
    _navigateToHome();
  }

  Future<void> _navigateToHome() async {
    final ok = await ApiService.health();
    await Future.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => ok ? const OnboardingScreen() : const LoginScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SplashBody(),
    );
  }
}

// Custom painter for drawing a stethoscope
class StethoscopePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blue.shade800
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    // Draw the tube
    final path = Path();
    path.moveTo(size.width * 0.2, size.height * 0.8);
    path.quadraticBezierTo(
      size.width * 0.5, size.height * 0.2,
      size.width * 0.8, size.height * 0.8,
    );
    canvas.drawPath(path, paint);

    // Draw the ear pieces
    canvas.drawCircle(
      Offset(size.width * 0.2, size.height * 0.8),
      5,
      paint,
    );
    canvas.drawCircle(
      Offset(size.width * 0.8, size.height * 0.8),
      5,
      paint,
    );

    // Draw the chest piece
    final chestPiecePaint = Paint()
      ..color = Colors.grey.shade400
      ..style = PaintingStyle.fill;
    canvas.drawCircle(
      Offset(size.width * 0.5, size.height * 0.2),
      15,
      chestPiecePaint,
    );
    canvas.drawCircle(
      Offset(size.width * 0.5, size.height * 0.2),
      15,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class SplashBody extends StatelessWidget {
  const SplashBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(0.5, 0.5),
          radius: 0.9,
          colors: [Color(0xFF48DAD3), Color(0xFF38C7C1)],
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Drop shadow behind the card to mimic the screenshot depth
          Positioned(
            bottom: MediaQuery.of(context).size.height * 0.36,
            child: Container(
              width: 240,
              height: 50,
              decoration: const BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Color(0x40000000),
                    blurRadius: 40,
                    spreadRadius: 5,
                    offset: Offset(0, 20),
                  ),
                ],
              ),
            ),
          ),
          // White rounded square card with the SVG logo inside
          Container(
            width: 220,
            height: 220,
            decoration: BoxDecoration(
              color: const Color(0xFF48DAD3),
              borderRadius: BorderRadius.circular(36),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x33000000),
                  blurRadius: 20,
                  offset: Offset(0, 14),
                ),
              ],
            ),
            padding: const EdgeInsets.all(20),
            child: SvgPicture.asset(
              'assets/images/logo.svg',
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}