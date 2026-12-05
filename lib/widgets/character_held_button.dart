import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../utils/responsive.dart';

/// A large, touch-friendly, character-held button.
///
/// Mirrors the original CSS `.bunny-holder` / `.back-button-holder` patterns:
/// - min 80x80 hit target (enforced by the child `svg`)
/// - gentle breathe animation while idle
/// - scale-down + slight rotation on press
/// - optional glow shadow for cards
class CharacterHeldButton extends StatefulWidget {
  const CharacterHeldButton({
    super.key,
    required this.svgAsset,
    required this.onTap,
    required this.viewBox,
    this.width = 520,
    this.height,
    this.breathe = true,
    this.pressScale = 0.94,
    this.pressRotation = -0.035,
    this.minTouch = 80,
    this.elevation = 0,
    this.shadowColor = Colors.black26,
  });

  final String svgAsset;
  final VoidCallback onTap;
  final String viewBox;
  final double width;
  final double? height;
  final bool breathe;
  final double pressScale;
  final double pressRotation;
  final double minTouch;
  final double elevation;
  final Color shadowColor;

  @override
  State<CharacterHeldButton> createState() => _CharacterHeldButtonState();
}

class _CharacterHeldButtonState extends State<CharacterHeldButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _breathe;
  bool _pressed = false;

  @override
  void initState() {
    super.initState();
    _breathe = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    if (widget.breathe) {
      _breathe.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _breathe.dispose();
    super.dispose();
  }

  double get _breatheScale => widget.breathe
      ? 1 + 0.05 * (0.5 - 0.5 * _breathe.value * 2)
      : 1.0;

  @override
  Widget build(BuildContext context) {
    final child = AspectRatio(
      aspectRatio: _aspectRatio(widget.viewBox),
      child: SvgPicture.asset(
        widget.svgAsset,
        fit: BoxFit.contain,
        placeholderBuilder: (_) => SizedBox(
          width: widget.width,
          height: widget.height ?? widget.width,
          child: const Center(
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      ),
    );

    return Semantics(
      button: true,
      label: 'زر',
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) => setState(() => _pressed = false),
        onTapCancel: () => setState(() => _pressed = false),
        onTap: widget.onTap,
        child: AnimatedBuilder(
          animation: _breathe,
          builder: (context, child) {
            final scale = _pressed ? widget.pressScale : _breatheScale;
            final rotation = _pressed ? widget.pressRotation : 0.0;
            final t = widget.breathe && !_pressed
                ? Curves.easeInOut.transform(_breathe.value)
                : 0.0;
            final s = widget.breathe && !_pressed
                ? 1 + 0.05 * (t - 0.5) * 2
                : scale;
            return Transform.scale(
              scale: s,
              child: Transform.rotate(
                angle: rotation,
                child: Container(
                  constraints: BoxConstraints(
                    minWidth: widget.minTouch,
                    minHeight: widget.minTouch,
                  ),
                  decoration: widget.elevation > 0
                      ? BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: widget.shadowColor,
                              blurRadius: 24 * widget.elevation,
                              offset: Offset(0, 8 * widget.elevation),
                            ),
                          ],
                        )
                      : null,
                  child: child,
                ),
              ),
            );
          },
          child: child,
        ),
      ),
    );
  }

  static double _aspectRatio(String viewBox) {
    final parts = viewBox.split(RegExp(r'\s+'));
    if (parts.length >= 4) {
      final w = double.tryParse(parts[2]);
      final h = double.tryParse(parts[3]);
      if (w != null && h != null && w > 0 && h > 0) {
        return w / h;
      }
    }
    return 1.0;
  }
}

/// A compact top-corner pill showing earned stars `n/5`.
class StarCounter extends StatelessWidget {
  const StarCounter({super.key, required this.earned, this.total = 5});

  final int earned;
  final int total;

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive.of(context);
    return Container(
      padding: responsive.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(responsive.s(50)),
        border: Border.all(color: AppColors.apricotLight, width: responsive.s(2)),
        boxShadow: [
          BoxShadow(
              color: Colors.black12,
              blurRadius: responsive.s(12),
              offset: Offset(0, responsive.s(4))),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.star, color: AppColors.apricot, size: responsive.s(20)),
          SizedBox(width: responsive.w(6)),
          Text(
            '$earned/$total',
            style: AppTextStyles.stageNumber.copyWith(
                fontSize: responsive.s(16)),
          ),
        ],
      ),
    );
  }
}