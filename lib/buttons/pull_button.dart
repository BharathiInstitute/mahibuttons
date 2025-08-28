import 'package:flutter/material.dart';

class PillButton extends StatefulWidget {
  final String text;
  const PillButton({super.key, required this.text});

  @override
  State<PillButton> createState() => _PillButtonState();
}

class _PillButtonState extends State<PillButton> {
  bool isHovered = false;
  bool isPressed = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() {
        isHovered = false;
        isPressed = false;
      }),
      child: GestureDetector(
        onTapDown: (_) => setState(() => isPressed = true),
        onTapUp: (_) => setState(() => isPressed = false),
        onTapCancel: () => setState(() => isPressed = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: 110, // Decreased width
          height: 38, // Decreased height
          padding: const EdgeInsets.all(0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            color: Colors.transparent,
            boxShadow: isHovered
                ? [
                    BoxShadow(
                      color: const Color(0xFFFACC15).withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : [],
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Animated background star effect
              AnimatedOpacity(
                duration: const Duration(milliseconds: 300),
                opacity: isHovered ? 1 : 0.1,
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  color: Colors.transparent,
                ),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    color: const Color(0xFFFACC15),
                    boxShadow: isHovered
                        ? [
                            BoxShadow(
                              color: const Color(0xFF292524),
                              blurRadius: 0,
                              offset: const Offset(2, 2),
                            ),
                            BoxShadow(
                              color: const Color(0xFFFAFAF9),
                              blurRadius: 0,
                              offset: const Offset(0, 0),
                              spreadRadius: 4,
                            ),
                          ]
                        : [
                            BoxShadow(
                              color: const Color(0xFFFACC15),
                              blurRadius: 0,
                              offset: const Offset(0.5, 0.5),
                            ),
                            BoxShadow(
                              color: const Color(0xFFFACC15),
                              blurRadius: 0,
                              offset: const Offset(1, 1),
                            ),
                            BoxShadow(
                              color: const Color(0xFFFACC15),
                              blurRadius: 0,
                              offset: const Offset(1.5, 1.5),
                            ),
                            BoxShadow(
                              color: const Color(0xFFFACC15),
                              blurRadius: 0,
                              offset: const Offset(2, 2),
                            ),
                            BoxShadow(
                              color: const Color(0xFF292524),
                              blurRadius: 0,
                              offset: const Offset(2, 2),
                              spreadRadius: 2,
                            ),
                            BoxShadow(
                              color: const Color(0xFF292524),
                              blurRadius: 0,
                              offset: const Offset(3, 3),
                              spreadRadius: 2,
                            ),
                          ],
                  ),
                  child: Center(
                    child: AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 150),
                      style: isHovered
                          ? const TextStyle(
                              color: Color(0xFF292524),
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            )
                          : const TextStyle(
                              color: Color(0xFF292524),
                              fontWeight: FontWeight.normal,
                              fontSize: 14,
                            ),
                      child: Text(widget.text),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}