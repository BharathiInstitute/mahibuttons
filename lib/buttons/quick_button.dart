import 'package:flutter/material.dart';

class QuickButton extends StatefulWidget {
  const QuickButton({super.key});

  @override
  State<QuickButton> createState() => _QuickButtonState();
}

class _QuickButtonState extends State<QuickButton> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            decoration: BoxDecoration(
              color: isHovered
                  ? const Color(0xFF7C4DFF)
                  : const Color(0xFF6A1B9A),
              borderRadius: BorderRadius.circular(50),
              border: Border.all(
                color: const Color(0xFFFFD300),
                width: 4,
              ),
            ),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: isHovered
                  ? _HoverBtn()
                  : _DefaultBtn(),
            ),
          ),
        ],
      ),
    );
  }
}

class _DefaultBtn extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      key: const ValueKey('default'),
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF6A1B9A),
        borderRadius: BorderRadius.circular(50),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.remove_red_eye, color: Colors.white, size: 20),
          const SizedBox(width: 8),
          const Text(
            "Quick View",
            style: TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.w500,
              letterSpacing: 1.2,
              textBaseline: TextBaseline.alphabetic,
            ),
          ),
        ],
      ),
    );
  }
}

class _HoverBtn extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      key: const ValueKey('hover'),
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF7C4DFF),
        borderRadius: BorderRadius.circular(50),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.shopping_cart, color: Color(0xFFFFD300), size: 20),
          const SizedBox(width: 8),
          const Text(
            "Shop Now",
            style: TextStyle(
              color: Color(0xFFFFD300),
              fontSize: 17,
              fontWeight: FontWeight.w500,
              letterSpacing: 1.2,
              textBaseline: TextBaseline.alphabetic,
            ),
          ),
        ],
      ),
    );
  }
}