import 'package:material_ui/material_ui.dart';
import 'package:mceasy_widget_v2/presentation/atoms/button/mceasy_button.dart';
import 'package:mceasy_widget_v2/presentation/molecules/time_picker/me_time_picker_dialog.dart';

Widget timePickerDialog(BuildContext c) => const _TimeDialogDemo();

class _TimeDialogDemo extends StatefulWidget {
  const _TimeDialogDemo();
  @override
  State<_TimeDialogDemo> createState() => _TimeDialogDemoState();
}

class _TimeDialogDemoState extends State<_TimeDialogDemo> {
  TimeOfDay? _t = const TimeOfDay(hour: 9, minute: 20);

  @override
  Widget build(BuildContext context) => Column(mainAxisSize: MainAxisSize.min, children: [
        MEButton(
          label: 'Open Time Picker',
          onTap: () async {
            final r = await showMETimePicker(context: context, initialTime: _t);
            if (r != null) setState(() => _t = r);
          },
        ),
        const SizedBox(height: 12),
        Text('Selected: ${_t?.format(context) ?? '-'}'),
      ]);
}
