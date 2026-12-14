import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:mceasy_widget_v2/presentation/atoms/theme/mceasy_colors.dart';
import 'package:mceasy_widget_v2/presentation/molecules/item/me_item.dart';
import 'package:mceasy_widget_v2/presentation/molecules/list_tile/me_list_tile.dart';
import '../forms/me_favorite_button_use_case.dart';

Widget listTile(BuildContext c) {
  final title = c.knobs.string(label: 'Title', initialValue: 'B 7068 TXN');
  final tag = c.knobs.string(label: 'Tag', initialValue: 'TN-003');
  final subtitle = c.knobs.string(label: 'Subtitle', initialValue: 'Eko Susilo · Tol Ngawi-Kertosono Km 12');
  final status = c.knobs.string(label: 'Status', initialValue: 'Berjalan');
  final caption = c.knobs.string(label: 'Caption', initialValue: '2 jam lalu');
  const palette = <String, Color>{
    'green100': Pallets.green100, 'green80': Pallets.green80, 'green60': Pallets.green60, 'green40': Pallets.green40,
    'red100': Pallets.red100, 'red80': Pallets.red80, 'red60': Pallets.red60, 'red40': Pallets.red40,
    'yellow100': Pallets.yellow100, 'yellow80': Pallets.yellow80, 'yellow60': Pallets.yellow60, 'yellow40': Pallets.yellow40,
    'navy100': Pallets.navy100, 'navy80': Pallets.navy80, 'navy60': Pallets.navy60, 'navy40': Pallets.navy40,
  };
  final colorName = c.knobs.object.dropdown<String>(
    label: 'Status color (Pallets)',
    initialOption: 'green60',
    options: ['none', ...palette.keys],
  );
  final color = palette[colorName];
  final size = c.knobs.object.dropdown<MEItemSize>(label: 'Size', options: MEItemSize.values, labelBuilder: (v) => v.name);
  final showFavorite = c.knobs.boolean(label: 'Show favorite', initialValue: true);
  final divider = c.knobs.boolean(label: 'Divider', initialValue: true);
  final tappable = c.knobs.boolean(label: 'Tappable', initialValue: true);
  return Align(
    alignment: Alignment.center,
    child: MEListTile(
      title: Text(title),
      tag: tag.isEmpty ? null : Text(tag),
      subtitle: subtitle.isEmpty ? null : Text(subtitle),
      status: status.isEmpty ? null : Text(status),
      caption: caption.isEmpty ? null : Text(caption),
      statusColor: color,
      size: size,
      trailing: showFavorite ? const FavDemo() : null,
      showDivider: divider,
      onTap: tappable ? () {} : null,
    ),
  );
}
