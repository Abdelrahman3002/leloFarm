import 'package:flutter/widgets.dart';

/// Scales UI dimensions proportionally to the current screen size so the
/// layout adapts to any display (phones, tablets, desktop browsers).
///
/// All values passed to the helpers are expressed in the *design* resolution
/// ([design]); they are converted to real screen pixels based on the actual
/// [MediaQuery] size. This keeps paddings, [Positioned] offsets, box sizes and
/// fonts in sync with the screen instead of being fixed pixel constants.
class Responsive {
  const Responsive._(this.size);

  final Size size;

  factory Responsive.of(BuildContext context) =>
      Responsive._(MediaQuery.sizeOf(context));

  /// Reference design resolution (matches the 1376x768 background art).
  static const Size design = Size(1376, 768);

  /// Horizontal scale factor.
  double get scaleW => size.width / design.width;

  /// Vertical scale factor.
  double get scaleH => size.height / design.height;

  /// Uniform scale factor (based on the shorter axis). Use for square shapes,
  /// icon sizes, font sizes and corner radii so they never get distorted.
  double get scale => scaleW < scaleH ? scaleW : scaleH;

  /// Convert a horizontal design value to screen pixels.
  double w(double value) => value * scaleW;

  /// Convert a vertical design value to screen pixels.
  double h(double value) => value * scaleH;

  /// Convert a uniform design value (fonts, icons, squares, radii).
  double s(double value) => value * scale;

  /// Uniform [EdgeInsets] from a single design value.
  EdgeInsets all(double value) => EdgeInsets.all(s(value));

  /// [EdgeInsets] from per-side design values.
  EdgeInsets padding({
    double left = 0,
    double top = 0,
    double right = 0,
    double bottom = 0,
  }) =>
      EdgeInsets.fromLTRB(w(left), h(top), w(right), h(bottom));

  /// [EdgeInsets] from horizontal/vertical design values.
  EdgeInsets symmetric({double horizontal = 0, double vertical = 0}) =>
      EdgeInsets.symmetric(horizontal: w(horizontal), vertical: h(vertical));
}