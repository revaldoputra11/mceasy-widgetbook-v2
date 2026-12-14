import 'package:material_ui/material_ui.dart';
import 'package:mceasy_widget_v2/presentation/molecules/time_picker/me_scroll_time_picker.dart';
import 'package:mceasy_widget_v2/presentation/molecules/time_picker/me_time_picker.dart';

Widget scrollTimePicker(BuildContext c) => SizedBox(
      width: 320,
      child: MEScrollTimePicker(initialValue: const METimeOfDay(hour: 9, minute: 30, second: 0), onChanged: (_) {}),
    );
