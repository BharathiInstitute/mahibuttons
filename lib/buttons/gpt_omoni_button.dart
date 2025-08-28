import 'package:flutter/material.dart';

class GptOmniButton extends StatelessWidget {
  const GptOmniButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(20),
        child: GestureDetector(
          onTap: () {},
          child: Container(
            height: 130,
            width: 130,
            decoration: BoxDecoration(
              color: const Color(0xFF356854),
              border: Border.all(color: Colors.black, width: 3),
              borderRadius: BorderRadius.circular(12),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black,
                  offset: Offset(4, 4),
                  blurRadius: 0,
                ),
              ],
            ),
            child: Stack(
              children: [
                // OpenAI Logo
                Positioned(
                  top: 20,
                  left: 20,
                  child: Container(
                    width: 90,
                    height: 90,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F1715),
                      borderRadius: BorderRadius.circular(45),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 10,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Center(
                      child: SizedBox(
                        width: 54,
                        height: 54,
                        child: CustomPaint(
                          painter: _OpenAiLogoPainter(),
                        ),
                      ),
                    ),
                  ),
                ),
                // Button Text
                Positioned(
                  bottom: 18,
                  left: 0,
                  right: 0,
                  child: Column(
                    children: const [
                      Text(
                        'Powered By',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'GPT-Omni',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.8,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// CustomPainter for OpenAI logo SVG path
class _OpenAiLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF10A37F)
      ..style = PaintingStyle.fill;
    final path = Path();
    // SVG path from the Vue code (simplified for Flutter)
    path.moveTo(size.width * 0.092, size.height * 0.183);
    path.cubicTo(
      size.width * 0.092, size.height * 0.183,
      size.width * 0.183, size.height * 0.092,
      size.width * 0.908, size.height * 0.092,
    );
    path.cubicTo(
      size.width * 0.908, size.height * 0.092,
      size.width * 0.817, size.height * 0.183,
      size.width * 0.817, size.height * 0.908,
    );
    path.cubicTo(
      size.width * 0.817, size.height * 0.908,
      size.width * 0.092, size.height * 0.908,
      size.width * 0.092, size.height * 0.183,
    );
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}