import 'package:material_ui/material_ui.dart';
import 'package:mceasy_widget_v2/presentation/molecules/accordion/me_accordion.dart';

Widget accordion(BuildContext c) => SizedBox(
      width: 320,
      child: MEAccordion<int>(initialValue: 1, children: const [
        MEAccordionItem(value: 1, title: Text('Satu'), child: Text('Isi satu')),
        MEAccordionItem(value: 2, title: Text('Dua'), child: Text('Isi dua')),
      ]),
    );
