import 'package:material_ui/material_ui.dart';
import 'package:mceasy_widget_v2/presentation/atoms/radio/me_radio.dart';

Widget radio(BuildContext c) => const MERadioGroup<String>(
    initialValue: 'a', items: [MERadio(value: 'a', label: Text('Radio A')), MERadio(value: 'b', label: Text('Radio B'))]);
