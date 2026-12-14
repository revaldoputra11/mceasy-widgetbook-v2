import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:mceasy_widget_v2/presentation/atoms/favorite/me_favorite_button.dart';

Widget favorite(BuildContext c) {
  final enabled = c.knobs.boolean(label: 'Enabled', initialValue: true);
  final size = c.knobs.double.slider(label: 'Size', initialValue: 24, min: 16, max: 48);
  return Center(child: FavDemo(enabled: enabled, size: size));
}

class FavDemo extends StatefulWidget {
  const FavDemo({super.key, this.enabled = true, this.size = 24});
  final bool enabled;
  final double size;
  @override
  State<FavDemo> createState() => _FavDemoState();
}

class _FavDemoState extends State<FavDemo> {
  bool on = false;
  @override
  Widget build(BuildContext context) => MEFavoriteButton(
      value: on, enabled: widget.enabled, size: widget.size, onChanged: (v) => setState(() => on = v));
}
