import 'package:flutter/material.dart';

class ClickButton extends StatefulWidget {
  final String text;
  const ClickButton({super.key, required this.text});

  @override
  State<ClickButton> createState() => _ClickButtonState();
}

class _ClickButtonState extends State<ClickButton> {
  bool isPressed = false;

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: (_) => setState(() => isPressed = true),
      onPointerUp: (_) => setState(() => isPressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        margin: EdgeInsets.only(top: isPressed ? 2 : 0),
        decoration: BoxDecoration(
          color: const Color(0xFFE67E22),
          border: Border.all(color: const Color(0xFFF39C12)),
          borderRadius: BorderRadius.circular(5),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFD35400),
              offset: Offset(0, isPressed ? 2 : 6),
              blurRadius: 0,
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 10),
        child: Text(
          widget.text,
          style: const TextStyle(
            color: Color(0xFFECF0F1),
            fontSize: 17,
          ),
        ),
      ),
    );
  }
}