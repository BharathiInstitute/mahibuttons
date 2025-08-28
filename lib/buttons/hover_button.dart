import 'package:flutter/material.dart';

class FancyButton extends StatefulWidget {
  const FancyButton({super.key});

  @override
  State<FancyButton> createState() => _FancyButtonState();
}

class _FancyButtonState extends State<FancyButton> {
  bool isHovered = false;
  bool isPressed = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => isPressed = true),
        onTapUp: (_) => setState(() => isPressed = false),
        onTapCancel: () => setState(() => isPressed = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          transform: isHovered
              ? Matrix4.translationValues(2, 2, 0)
              : Matrix4.identity(),
          decoration: BoxDecoration(
            color: isHovered ? Colors.pink : Colors.yellow,
            border: Border.all(width: 4, color: Colors.black),
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.black,
                offset: isHovered ? const Offset(2, 3) : const Offset(4, 6),
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // text
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                child: Text(
                  isHovered ? "Hover" : "Button",
                  key: ValueKey(isHovered),
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 20),
              // arrow circle
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: EdgeInsets.only(left: isHovered ? 8 : 0),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isHovered ? Colors.yellow : Colors.pink,
                  border: Border.all(width: 4, color: Colors.black),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.arrow_forward,
                  size: 25,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}