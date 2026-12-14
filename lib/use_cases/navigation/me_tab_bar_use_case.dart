import 'package:material_ui/material_ui.dart';
import 'package:mceasy_widget_v2/presentation/atoms/text/mceasy_text.dart';
import 'package:mceasy_widget_v2/presentation/atoms/text/mceasy_text_type.dart';
import 'package:mceasy_widget_v2/presentation/molecules/tab_bar/me_tab_bar.dart';

Widget tabBar(BuildContext c) => SizedBox(
      height: 320,
      child: METabBar(tabs: [
        for (final n in const ['Overview', 'Vehicles', 'Drivers'])
          METabItem(label: n, content: Center(child: METext(text: '$n content', type: METextType.p))),
      ]),
    );
