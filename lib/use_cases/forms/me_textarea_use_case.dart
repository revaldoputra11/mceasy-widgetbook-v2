import 'package:material_ui/material_ui.dart';
import 'package:mceasy_widget_v2/presentation/atoms/text_field/me_textarea.dart';

Widget textarea(BuildContext c) =>
    const SizedBox(width: 320, child: METextarea(hint: 'METextarea (3-8 baris)', maxLength: 200));
