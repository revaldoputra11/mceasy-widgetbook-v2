import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:mceasy_widget_v2/presentation/molecules/time_picker/me_time_picker.dart';

Widget timePicker(BuildContext c) {
  final period = c.knobs.boolean(label: 'Period (AM/PM)', initialValue: false);
  final seconds = c.knobs.boolean(label: 'Show seconds', initialValue: true);
  final enabled = c.knobs.boolean(label: 'Enabled', initialValue: true);
  return KeyedSubtree(
    key: ValueKey((period, seconds, enabled)), // paksa rebuild: state picker menyimpan field
    child: period
        ? METimePicker.period(showSeconds: seconds, enabled: enabled)
        : METimePicker(showSeconds: seconds, enabled: enabled),
  );
}
