import 'package:flutter/material.dart';
import 'package:mceasy_widget_v2/presentation/molecules/tabs/me_tabs.dart';

Widget tabs(BuildContext c) => SizedBox(
      width: 320,
      child: METabs<int>(value: 1, tabs: const [
        METab(value: 1, child: Text('Satu'), content: Text('Isi satu')),
        METab(value: 2, child: Text('Dua'), content: Text('Isi dua')),
      ]),
    );
