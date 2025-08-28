import 'package:flutter/material.dart';

class SocialMediaButtonBar extends StatelessWidget {
  const SocialMediaButtonBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        _SocialIcon(
          tooltip: 'Facebook',
          color: Color(0xFF1877f2),
          icon: Icons.facebook_rounded,
          fontSize: 24, // Set Facebook icon font size
        ),
        SizedBox(width: 30),
        _SocialIcon(
          tooltip: 'Twitter',
          color: Color(0xFF1da1f2),
          icon: Icons.alternate_email,
        ),
        SizedBox(width: 30),
        _SocialIcon(
          tooltip: 'Instagram',
          color: Color.fromARGB(255, 165, 9, 53),
          icon: Icons.camera_alt,
          fontSize: 24, // Set Instagram icon font size
        ),
      ],
    );
  }
}

class _SocialIcon extends StatefulWidget {
  final String tooltip;
  final Color color;
  final IconData icon;
  final double? fontSize; // Add fontSize property

  const _SocialIcon({
    required this.tooltip,
    required this.color,
    required this.icon,
    this.fontSize, // Optional
  });

  @override
  State<_SocialIcon> createState() => _SocialIconState();
}

class _SocialIconState extends State<_SocialIcon> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: SizedBox(
        width: 80,
        height: 70,
        child: Stack(
          alignment: Alignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Icon(
                widget.icon,
                color: isHovered ? widget.color : Colors.grey[800],
                size: widget.fontSize ?? 28, // Use custom font size if provided
              ),
            ),
            Positioned(
              top: isHovered ? 0 : 20,
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 300),
                opacity: isHovered ? 1 : 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                  decoration: BoxDecoration(
                    color: widget.color,
                    borderRadius: BorderRadius.circular(5),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Text(
                    widget.tooltip,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}