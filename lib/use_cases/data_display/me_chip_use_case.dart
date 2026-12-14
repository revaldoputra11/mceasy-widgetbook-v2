import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:mceasy_widget_v2/presentation/atoms/chip/me_chip.dart';

Widget chip(BuildContext c) {
  final variant = c.knobs.object.dropdown<MEChipVariant>(
    label: 'Variant',
    options: MEChipVariant.values,
    initialOption: MEChipVariant.primary,
    labelBuilder: (v) => v.name,
  );
  final label = c.knobs.string(label: 'Label', initialValue: 'Active');
  final interactive = c.knobs.boolean(label: 'Interactive', initialValue: false);
  final selected = c.knobs.boolean(label: 'Selected', initialValue: false);
  final removable = c.knobs.boolean(label: 'Removable', initialValue: false);
  return MEChip(
    variant: variant,
    label: Text(label),
    selected: interactive && selected,
    onPressed: interactive ? () {} : null,
    onDeleted: removable ? () {} : null,
  );
}

Widget chipSamples() => const Wrap(spacing: 8, runSpacing: 8, children: [
      MEChip.primary(label: Text('Active')),
      MEChip.secondary(label: Text('Idle')),
      MEChip.destructive(label: Text('Offline')),
      MEChip.outline(label: Text('Draft')),
      MEChip.ghost(label: Text('Ghost')),
    ]);
