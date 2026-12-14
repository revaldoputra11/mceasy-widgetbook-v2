import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:mceasy_widget_v2/presentation/atoms/button/me_icon_button.dart';

Widget iconButton(BuildContext c) {
  const icons = <String, IconData>{
    'notifications': Icons.notifications_outlined,
    'add': Icons.add,
    'edit': Icons.edit,
    'share': Icons.share,
    'delete': Icons.delete,
    'more': Icons.more_horiz,
  };
  final variant = c.knobs.object.dropdown<MEIconButtonVariant>(
      label: 'Variant', options: MEIconButtonVariant.values, labelBuilder: (v) => v.name);
  final icon = c.knobs.object.dropdown<String>(label: 'Icon', options: icons.keys.toList());
  final size = c.knobs.double.slider(label: 'Size', initialValue: 40, min: 24, max: 80);
  final iconSize = c.knobs.double.slider(label: 'Icon size', initialValue: 18, min: 12, max: 40);
  final iconColor = c.knobs.colorOrNull(label: 'Icon color', initialValue: null);
  final backgroundColor = c.knobs.colorOrNull(label: 'Background color', initialValue: null);
  final borderColor = c.knobs.colorOrNull(label: 'Border color', initialValue: null);
  final enabled = c.knobs.boolean(label: 'Enabled', initialValue: true);
  final tooltip = c.knobs.string(label: 'Tooltip');
  return Center(
    child: MEIconButton(
      icon: icons[icon]!,
      variant: variant,
      size: size,
      iconSize: iconSize,
      iconColor: iconColor,
      backgroundColor: backgroundColor,
      borderColor: borderColor,
      enabled: enabled,
      tooltip: tooltip.isEmpty ? null : tooltip,
      onPressed: () {},
    ),
  );
}

Widget iconButtonVariants(BuildContext c) => Wrap(spacing: 12, runSpacing: 12, children: [
      MEIconButton(icon: Icons.add, onPressed: () {}, tooltip: 'Primary'),
      MEIconButton.secondary(icon: Icons.edit, onPressed: () {}, tooltip: 'Secondary'),
      MEIconButton.outline(icon: Icons.share, onPressed: () {}, tooltip: 'Outline'),
      MEIconButton.ghost(icon: Icons.more_horiz, onPressed: () {}, tooltip: 'Ghost'),
      MEIconButton.destructive(icon: Icons.delete, onPressed: () {}, tooltip: 'Destructive'),
      const MEIconButton(icon: Icons.add, enabled: false),
    ]);
