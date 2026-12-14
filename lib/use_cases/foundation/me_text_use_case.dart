import 'package:flutter/material.dart';
import 'package:mceasy_widget_v2/presentation/atoms/text/mceasy_text.dart';
import 'package:mceasy_widget_v2/presentation/atoms/text/mceasy_text_type.dart';

Widget text(BuildContext c) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      for (final t in METextType.values) METext(text: '${t.name} — The quick brown fox', type: t),
    ]);
