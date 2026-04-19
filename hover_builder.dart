import 'package:flutter/material.dart';

/// EditorialHoverBuilder
/// Mouse hover (üzerine gelme) durumunu algılayıp altındaki widget'lara
/// animasyonlu tepkiler vermesini sağlayan yardımcı araçtır.
class EditorialHoverBuilder extends StatefulWidget {
  final Widget Function(BuildContext context, bool isHovered) builder;
  final VoidCallback onTap;

  const EditorialHoverBuilder({
    super.key,
    required this.builder,
    required this.onTap,
  });

  @override
  State<EditorialHoverBuilder> createState() => _EditorialHoverBuilderState();
}

class _EditorialHoverBuilderState extends State<EditorialHoverBuilder> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        // Kartın geneli için %2'lik hafif, elegant bir büyüme animasyonu
        child: AnimatedScale(
          scale: _isHovered ? 1.02 : 1.0,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeOutQuart,
          child: widget.builder(context, _isHovered),
        ),
      ),
    );
  }
}
