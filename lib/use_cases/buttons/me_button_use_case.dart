import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:mceasy_widget_v2/presentation/atoms/button/mceasy_button.dart';

Widget button(BuildContext c) {
  final variant = c.knobs.object.dropdown<String>(label: 'Variant', options: ['elevated', 'outline']);
  final label = c.knobs.string(label: 'Label', initialValue: 'Submit');
  final icon = c.knobs.boolean(label: 'Leading icon', initialValue: false);
  final iconData = icon ? Icons.add : null;
  return variant == 'outline'
      ? MEButton.outline(label: label, icon: iconData, onTap: () {})
      : MEButton(label: label, icon: iconData, onTap: () {});
}
