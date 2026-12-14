import 'package:material_ui/material_ui.dart';
import 'package:mceasy_widget_v2/presentation/atoms/checkbox/me_checkbox.dart';

Widget checkbox(BuildContext c) => const Row(children: [
      MECheckbox(value: true, label: Text('Checkbox')),
      SizedBox(width: 16),
      MECheckbox(value: false, label: Text('Off')),
    ]);
