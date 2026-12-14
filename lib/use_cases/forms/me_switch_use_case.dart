import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:mceasy_widget_v2/presentation/atoms/switch/me_switch.dart';

Widget switcher(BuildContext c) {
  final enabled = c.knobs.boolean(label: 'Enabled', initialValue: true);
  return _SwitchDemo(enabled: enabled);
}

class _SwitchDemo extends StatefulWidget {
  const _SwitchDemo({required this.enabled});
  final bool enabled;
  @override
  State<_SwitchDemo> createState() => _SwitchDemoState();
}

class _SwitchDemoState extends State<_SwitchDemo> {
  bool on = true;
  @override
  Widget build(BuildContext context) =>
      MESwitch(value: on, enabled: widget.enabled, onChanged: (v) => setState(() => on = v));
}
