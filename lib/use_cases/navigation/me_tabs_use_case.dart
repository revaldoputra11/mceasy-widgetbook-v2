import 'package:material_ui/material_ui.dart';
import 'package:mceasy_widget_v2/presentation/molecules/tabs/me_tabs.dart';

Widget tabs(BuildContext c) => SizedBox(
      width: 320,
      child: METabs<int>(value: 1, tabs: const [
        METab(value: 1, content: Text('Isi satu'), child: Text('Satu')),
        METab(value: 2, content: Text('Isi dua'), child: Text('Dua')),
      ]),
    );
