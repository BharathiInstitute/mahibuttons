import 'package:flutter/material.dart';

class GlitchButton extends StatefulWidget {
  const GlitchButton({super.key});

  @override
  State<GlitchButton> createState() => _GlitchButtonState();
}

class _GlitchButtonState extends State<GlitchButton> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool isHovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.linear);
  }

  void _onEnter(PointerEvent _) {
    setState(() => isHovered = true);
    _controller.forward(from: 0);
  }

  void _onExit(PointerEvent _) {
    setState(() => isHovered = false);
    _controller.stop();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Simulate glitch effect by shifting and coloring text
  Widget _buildGlitchText() {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        double progress = _animation.value;
        // Sequence of glitch positions and colors
        List<Offset> offsets = [
          const Offset(0, -10),
          const Offset(-10, 10),
          const Offset(10, 0),
          const Offset(-10, 10),
          const Offset(10, -10),
          const Offset(-10, 10),
          const Offset(10, -10),
          const Offset(-10, 10),
          const Offset(10, -10),
          const Offset(-10, 10),
          const Offset(0, 0),
        ];
        List<Color> colors = [
          Colors.white,
          const Color(0xFF1df2f0),
          const Color(0xFFE94BE8),
          Colors.white,
          const Color(0xFF1df2f0),
          const Color(0xFFE94BE8),
          Colors.white,
          const Color(0xFF1df2f0),
          const Color(0xFFE94BE8),
          Colors.white,
          Colors.white,
        ];
        int idx = (progress * (offsets.length - 1)).floor();
        Offset offset = offsets[idx];
        Color color = colors[idx];

        return Stack(
          children: [
            // Glitch shadow
            if (isHovered)
              Positioned(
                left: offset.dx,
                top: offset.dy,
                child: Text(
                  'GLITCH',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: color,
                    shadows: [
                      Shadow(
                        color: const Color(0xFF1df2f0),
                        offset: const Offset(-3, -3),
                        blurRadius: 0,
                      ),
                      Shadow(
                        color: const Color(0xFFE94BE8),
                        offset: const Offset(3, 3),
                        blurRadius: 0,
                      ),
                    ],
                  ),
                ),
              ),
            // Main text
            Text(
              'GLITCH',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                shadows: isHovered
                    ? [
                        const Shadow(
                          color: Color(0xFF1df2f0),
                          offset: Offset(-1, -1),
                          blurRadius: 0,
                        ),
                        const Shadow(
                          color: Color(0xFFE94BE8),
                          offset: Offset(1, 1),
                          blurRadius: 0,
                        ),
                      ]
                    : [],
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: _onEnter,
      onExit: _onExit,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 50),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(5),
          border: Border.all(
            color: isHovered ? const Color(0xFF00FFD5) : Colors.transparent,
            width: isHovered ? 3 : 0,
          ),
          boxShadow: isHovered
              ? [
                  const BoxShadow(
                    color: Color(0xFF00FFD5),
                    offset: Offset(0, 10),
                    blurRadius: 10,
                    spreadRadius: -10,
                  ),
                ]
              : [],
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Glitch effect
            _buildGlitchText(),
            // Main content
            Text(
              'GLITCH',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}