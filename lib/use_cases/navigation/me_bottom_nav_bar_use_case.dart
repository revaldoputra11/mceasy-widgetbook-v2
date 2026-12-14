import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:mceasy_widget_v2/presentation/molecules/bottom_nav_bar/me_bottom_nav_bar.dart';
import '../shared/screen.dart';

Widget bottomNavBar(BuildContext c) {
  final count = c.knobs.int.slider(label: 'Item count', initialValue: 4, min: 2, max: 4);
  return screen(c, _BottomNavDemo(count: count));
}

class _BottomNavDemo extends StatefulWidget {
  const _BottomNavDemo({required this.count});
  final int count;
  @override
  State<_BottomNavDemo> createState() => _BottomNavDemoState();
}

class _BottomNavDemoState extends State<_BottomNavDemo> {
  int i = 0;
  static const _all = [
    MENavItem(icon: Icons.home_outlined, title: 'Home'),
    MENavItem(icon: Icons.map_outlined, title: 'Live View'),
    MENavItem(icon: Icons.bar_chart_outlined, title: 'Reports'),
    MENavItem(icon: Icons.settings_outlined, title: 'Settings'),
  ];
  @override
  void didUpdateWidget(_BottomNavDemo old) {
    super.didUpdateWidget(old);
    if (i >= widget.count) i = 0;
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        bottomNavigationBar: MEBottomNavBar(
          items: _all.take(widget.count).toList(),
          currentIndex: i,
          onTap: (v) => setState(() => i = v),
        ),
        body: const SizedBox.shrink(),
      );
}
