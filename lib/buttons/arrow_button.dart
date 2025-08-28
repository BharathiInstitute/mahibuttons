import 'package:flutter/material.dart';

class ArrowButton extends StatefulWidget {
  const ArrowButton({super.key});

  @override
  State<ArrowButton> createState() => _ArrowButtonState();
}

class _ArrowButtonState extends State<ArrowButton> with SingleTickerProviderStateMixin {
  bool isHovered = false;
  bool isFocused = false;
  late AnimationController _controller;
  late Animation<double> _arrowAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    _arrowAnim = Tween<double>(begin: 0, end: 16).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleHover(bool hover) {
    setState(() => isHovered = hover);
    if (hover || isFocused) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  void _handleFocus(bool focus) {
    setState(() => isFocused = focus);
    if (focus || isHovered) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _handleHover(true),
      onExit: (_) => _handleHover(false),
      child: Focus(
        onFocusChange: _handleFocus,
        child: GestureDetector(
          onTap: () {},
          child: SizedBox(
            width: 76,
            height: 76,
            child: Stack(
              children: [
                // Outer border (before)
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 400),
                  left: 7,
                  top: 7,
                  right: 7,
                  bottom: 7,
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 400),
                    opacity: (isHovered || isFocused) ? 0 : 1,
                    child: Transform.scale(
                      scale: (isHovered || isFocused) ? 0.7 : 1,
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: const Color.fromARGB(255, 220, 3, 111),
                            width: 4,
                          ),
                          borderRadius: BorderRadius.circular(56),
                        ),
                      ),
                    ),
                  ),
                ),
                // Animated border (after)
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 400),
                  left: 7,
                  top: 7,
                  right: 7,
                  bottom: 7,
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 400),
                    opacity: (isHovered || isFocused) ? 1 : 0,
                    child: Transform.scale(
                      scale: (isHovered || isFocused) ? 1 : 1.3,
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: const Color(0xFF96DAF0),
                            width: 4,
                          ),
                          borderRadius: BorderRadius.circular(56),
                        ),
                      ),
                    ),
                  ),
                ),
                // Animated single arrow icon in center
                Center(
                  child: AnimatedBuilder(
                    animation: _arrowAnim,
                    builder: (context, child) {
                      return Transform.translate(
                        offset: Offset(_arrowAnim.value, 0),
                        child: child,
                      );
                    },
                    child: _ArrowIcon(),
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

class _ArrowIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 24,
      height: 24,
      child: CustomPaint(
        painter: _ArrowPainter(),
      ),
    );
  }
}

class _ArrowPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color.fromARGB(255, 199, 12, 12) // Arrow color
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // Draw a centered left arrow
    final centerY = size.height * 0.5;
    final startX = size.width * 0.7;
    final endX = size.width * 0.3;

    // Arrow shaft
    canvas.drawLine(
      Offset(startX, centerY),
      Offset(endX, centerY),
      paint,
    );
    // Arrow head (top)
    canvas.drawLine(
      Offset(endX, centerY),
      Offset(endX + 6, centerY - 6),
      paint,
    );
    // Arrow head (bottom)
    canvas.drawLine(
      Offset(endX, centerY),
      Offset(endX + 6, centerY + 6),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}