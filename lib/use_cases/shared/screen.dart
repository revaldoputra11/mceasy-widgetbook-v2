import 'package:material_ui/material_ui.dart';

/// BrandModeAddon wraps use-cases in Center + scroll view with 16px padding
/// (unbounded height). A Scaffold needs a bounded box, so give it the full
/// screen size and let OverflowBox cancel the 16px padding (flush like mceasy_ui).
Widget screen(BuildContext c, Widget child) {
  final size = MediaQuery.sizeOf(c);
  return SizedBox(
    width: size.width - 32,
    height: size.height - 32,
    child: OverflowBox(
      minWidth: size.width,
      maxWidth: size.width,
      minHeight: size.height,
      maxHeight: size.height,
      child: child,
    ),
  );
}
