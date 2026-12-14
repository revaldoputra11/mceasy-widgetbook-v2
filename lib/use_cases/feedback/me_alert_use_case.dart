import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:mceasy_widget_v2/presentation/molecules/alert/me_alert.dart';

Widget alert(BuildContext c) {
  final destructive = c.knobs.object.dropdown<String>(label: 'Variant', options: ['primary', 'destructive']) == 'destructive';
  final title = c.knobs.string(label: 'Title', initialValue: 'Perhatian');
  final desc = c.knobs.string(label: 'Description', initialValue: 'Perubahan tersimpan.');
  final icon = c.knobs.boolean(label: 'Show icon', initialValue: false) ? const Icon(Icons.info_outline) : null;
  final t = title.isEmpty ? null : Text(title);
  final d = desc.isEmpty ? null : Text(desc);
  return SizedBox(
    width: 320,
    child: destructive
        ? MEAlert.destructive(icon: icon, title: t, description: d)
        : MEAlert(icon: icon, title: t, description: d),
  );
}
