import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:mceasy_widget_v2/presentation/atoms/chip/me_chip.dart';
import 'package:mceasy_widget_v2/presentation/molecules/item/me_item.dart';

Widget item(BuildContext c) {
  final variant = c.knobs.object.dropdown<String>(label: 'Variant', options: ['primary', 'outline', 'muted']);
  final size = c.knobs.object.dropdown<MEItemSize>(label: 'Size', options: MEItemSize.values, labelBuilder: (v) => v.name);
  final title = c.knobs.string(label: 'Title', initialValue: 'B 1234 XYZ — Vehicle');
  final desc = c.knobs.string(label: 'Description', initialValue: 'Ahmad Febri · Active');
  final media = c.knobs.boolean(label: 'Show media', initialValue: true);
  final actions = c.knobs.boolean(label: 'Show actions', initialValue: true);
  final clickable = c.knobs.boolean(label: 'Clickable', initialValue: false);

  final t = title.isEmpty ? null : Text(title);
  final d = desc.isEmpty ? null : Text(desc);
  final m = media ? MEItemMedia.icon(const Icon(Icons.local_shipping_outlined)) : null;
  final a = actions ? const MEChip.primary(label: Text('Active')) : null;
  final tap = clickable ? () {} : null;
  return SizedBox(
    width: 480,
    child: switch (variant) {
      'outline' => MEItem.outline(title: t, description: d, media: m, actions: a, size: size, onPressed: tap),
      'muted' => MEItem.muted(title: t, description: d, media: m, actions: a, size: size, onPressed: tap),
      _ => MEItem(title: t, description: d, media: m, actions: a, size: size, onPressed: tap),
    },
  );
}
