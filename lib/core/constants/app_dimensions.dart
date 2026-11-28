import 'package:material_ui/material_ui.dart';

class AppDimensions {
  AppDimensions._();

  static const double designWidth = 390;
  static const double designHeight = 844;

  static double width(BuildContext context, double value) {
    final scale = MediaQuery.sizeOf(context).width / designWidth;
    return (value * scale).clamp(value * 0.85, value * 1.25).toDouble();
  }

  static double height(BuildContext context, double value) {
    final scale = MediaQuery.sizeOf(context).height / designHeight;
    return (value * scale).clamp(value * 0.8, value * 1.15).toDouble();
  }

  static double fontSize(BuildContext context, double value) {
    final scale = MediaQuery.sizeOf(context).width / designWidth;
    return (value * scale).clamp(value * 0.9, value * 1.2).toDouble();
  }
}
