import 'package:material_ui/material_ui.dart';
import 'package:mceasy_widget_v2/presentation/molecules/autocomplete/me_autocomplete_field.dart';

Widget autocomplete(BuildContext c) => SizedBox(
      width: 320,
      child: MEAutocompleteField<String>(
        options: const ['Beras', 'Gula', 'Garam'],
        optionLabel: (s) => s,
        onSelected: (_) {},
        label: 'Nama barang',
        isRequired: true,
      ),
    );
