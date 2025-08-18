import 'package:flutter/material.dart';
import 'home_screen.dart';
import '../models/user_model.dart';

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
    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return;

    // You'll need to determine the actual userRole here
    UserRole currentUserRole = UserRole.customer; // Example: Replace with actual logic

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => HomeScreen(userRole: currentUserRole)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF40E0D0), // Turquoise background color
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo
            Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Green cross
                  Icon(
                    Icons.add,
                    size: 80,
                    color: const Color(0xFF1E8C4E),
                  ),
                  // Pill icon positioned to the right of the cross
                  Positioned(
                    right: 35,
                    bottom: 55,
                    child: Container(
                      width: 30,
                      height: 15,
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E8C4E),
                        borderRadius: BorderRadius.circular(7.5),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // App name
            const Text(
              'CureCart',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E8C4E),
              ),
            ),
            const SizedBox(height: 40),
            // Stethoscope image
            SizedBox(
              width: 200,
              height: 100,
              child: CustomPaint(
                painter: StethoscopePainter(),
              ),
            ),
          ],
        ),
      ),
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