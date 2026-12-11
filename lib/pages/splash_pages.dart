import 'package:flutter/material.dart';
import 'package:smart_bill/pages/welcome_pages.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 4), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const WelcomePage(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF075C50),
              Color(0xFF003D36),
              Color(0xFF001F1C),
            ],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Column(
                  children: [
                    const SizedBox(height: 85),

                    // SmartBill Logo
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 75,
                          height: 55,
                          child: Stack(
                            children: [
                              const Positioned(
                                left: 5,
                                top: 2,
                                child: Icon(
                                  Icons.receipt_long_outlined,
                                  size: 48,
                                  color: Color(0xFF061F50),
                                ),
                              ),
                              Positioned(
                                right: 0,
                                bottom: 5,
                                child: Container(
                                  padding: const EdgeInsets.all(3),
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF00BFA5),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.check,
                                    size: 18,
                                    color: Color(0xFF003D36),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 5),
                        RichText(
                          text: const TextSpan(
                            style: TextStyle(
                              fontSize: 35,
                              fontWeight: FontWeight.bold,
                              letterSpacing: -1.5,
                            ),
                            children: [
                              TextSpan(
                                text: 'Smart',
                                style: TextStyle(
                                  color: Color(0xFF071F50),
                                ),
                              ),
                              TextSpan(
                                text: 'Bill',
                                style: TextStyle(
                                  color: Color(0xFF00C5AD),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 28),

                    const Text(
                      'Hardware Shop Management',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFFD0E0DC),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 36),

                    const Text(
                      'Smarter Billing\nBetter Stock\nHigher Profits',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFFD0E0DC),
                        fontSize: 17,
                        height: 1.55,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    // Illustration
                    const Expanded(
                      child: Center(
                        child: SmartBillIllustration(),
                      ),
                    ),

                    const SizedBox(height: 28),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

// SmartBill billing illustration
class SmartBillIllustration extends StatelessWidget {
  const SmartBillIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.05,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Growth chart and arrow
          Positioned.fill(
            child: CustomPaint(
              painter: GrowthChartPainter(),
            ),
          ),

          // Receipt
          Positioned(
            left: 35,
            bottom: 35,
            child: Transform.rotate(
              angle: -0.07,
              child: Container(
                width: 155,
                height: 180,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F3FF),
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.25),
                      blurRadius: 12,
                      offset: const Offset(3, 7),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Center(
                      child: Icon(
                        Icons.shopping_cart_outlined,
                        size: 48,
                        color: Color(0xFF082B63),
                      ),
                    ),
                    const SizedBox(height: 12),
                    _receiptLine(95),
                    _receiptLine(110),
                    _receiptLine(85),
                    _receiptLine(105),
                    const Spacer(),
                    Container(
                      height: 8,
                      width: 65,
                      decoration: BoxDecoration(
                        color: const Color(0xFF9BB2E8),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Calculator
          Positioned(
            right: 12,
            bottom: 28,
            child: Transform.rotate(
              angle: 0.16,
              child: Container(
                width: 125,
                height: 145,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF092B64),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: const Color(0xFF315B9A),
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(4, 7),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Container(
                      height: 30,
                      decoration: BoxDecoration(
                        color: const Color(0xFFB9E8FF),
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    const SizedBox(height: 9),
                    Expanded(
                      child: GridView.count(
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 3,
                        mainAxisSpacing: 5,
                        crossAxisSpacing: 5,
                        children: List.generate(
                          9,
                          (index) => Container(
                            decoration: BoxDecoration(
                              color: index == 8
                                  ? const Color(0xFF00CDB5)
                                  : const Color(0xFF315B9A),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: index == 8
                                ? const Icon(
                                    Icons.drag_handle,
                                    color: Colors.white,
                                  )
                                : null,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Coins
          Positioned(
            left: 0,
            bottom: 35,
            child: SizedBox(
              width: 90,
              height: 95,
              child: Stack(
                children: [
                  Positioned(
                    left: 8,
                    bottom: 5,
                    child: Column(
                      children: List.generate(
                        4,
                        (index) => Container(
                          width: 55,
                          height: 13,
                          margin: const EdgeInsets.only(bottom: 2),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFB51B),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: const Color(0xFFFFD65A),
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 61,
                      height: 61,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFB51B),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFFFFE18A),
                          width: 4,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.25),
                            blurRadius: 7,
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Text(
                          '₹',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 39,
                            fontWeight: FontWeight.bold,
                          ),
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

  static Widget _receiptLine(double width) {
    return Container(
      height: 7,
      width: width,
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF8EA8E2),
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}

// Draws the rising bars and growth arrow
class GrowthChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final barPaint = Paint()
      ..color = const Color(0xFF00C5B4)
      ..style = PaintingStyle.fill;

    final bars = [
      Rect.fromLTWH(
        size.width * 0.55,
        size.height * 0.43,
        size.width * 0.10,
        size.height * 0.22,
      ),
      Rect.fromLTWH(
        size.width * 0.68,
        size.height * 0.35,
        size.width * 0.10,
        size.height * 0.30,
      ),
      Rect.fromLTWH(
        size.width * 0.81,
        size.height * 0.25,
        size.width * 0.10,
        size.height * 0.40,
      ),
    ];

    for (final bar in bars) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          bar,
          const Radius.circular(5),
        ),
        barPaint,
      );
    }

    final arrowPaint = Paint()
      ..color = const Color(0xFF00CDBB)
      ..strokeWidth = 9
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final arrowPath = Path()
      ..moveTo(size.width * 0.38, size.height * 0.58)
      ..quadraticBezierTo(
        size.width * 0.63,
        size.height * 0.54,
        size.width * 0.88,
        size.height * 0.12,
      );

    canvas.drawPath(arrowPath, arrowPaint);

    final arrowHead = Path()
      ..moveTo(size.width * 0.88, size.height * 0.12)
      ..lineTo(size.width * 0.77, size.height * 0.16)
      ..lineTo(size.width * 0.86, size.height * 0.25)
      ..close();

    canvas.drawPath(
      arrowHead,
      Paint()
        ..color = const Color(0xFF00CDBB)
        ..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
