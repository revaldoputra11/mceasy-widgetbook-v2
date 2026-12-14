import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:mceasy_widget_v2/presentation/atoms/text_field/enum.dart';
import 'package:mceasy_widget_v2/presentation/atoms/text_field/me_input_field.dart';

Widget inputField(BuildContext c) {
  final type = c.knobs.object.dropdown<MEInputType>(
    label: 'Type',
    options: MEInputType.values,
    labelBuilder: (v) => v.name,
  );
  final hint = c.knobs.string(label: 'Hint', initialValue: 'Ketik di sini');
  final prefix = c.knobs.boolean(label: 'Prefix icon', initialValue: false);
  final required = c.knobs.boolean(label: 'Required', initialValue: false);
  final enabled = c.knobs.boolean(label: 'Enabled', initialValue: true);
  final readOnly = c.knobs.boolean(label: 'Read only', initialValue: false);
  final multiline = c.knobs.boolean(label: 'Multiline', initialValue: false);
  return SizedBox(
    width: 320,
    child: MEInputField(
      key: ValueKey((type, prefix, required, multiline)),
      type: type,
      hint: hint.isEmpty ? null : hint,
      prefixIcon: prefix ? const Icon(Icons.search) : null,
      isRequired: required,
      enabled: enabled,
      readOnly: readOnly,
      minLines: multiline ? 3 : 1,
      maxLines: multiline ? 5 : 1,
    ),
  );
}
