import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:mceasy_widget_v2/presentation/molecules/menu/me_context_menu.dart';
import 'package:mceasy_widget_v2/presentation/molecules/menu/me_menubar.dart';
import '../shared/screen.dart';

Widget menubar(BuildContext c) {
  final selectOnHover = c.knobs.boolean(label: 'Select on hover', initialValue: true);
  MEContextMenuItem item(String t, {String? shortcut, bool enabled = true}) => MEContextMenuItem(
        enabled: enabled,
        trailing: shortcut == null ? null : Text(shortcut),
        onPressed: () {},
        child: Text(t),
      );
  return screen(
    c,
    Align(
      alignment: Alignment.topCenter,
      child: Padding(
        padding: const EdgeInsets.only(top: 48),
        child: MEMenubar(
          selectOnHover: selectOnHover,
          items: [
            MEMenubarItem(items: [
              item('New', shortcut: '⌘N'),
              item('Open', shortcut: '⌘O'),
              item('Save', shortcut: '⌘S'),
              item('Export', enabled: false),
            ], child: const Text('File')),
            MEMenubarItem(items: [
              item('Cut', shortcut: '⌘X'),
              item('Copy', shortcut: '⌘C'),
              item('Paste', shortcut: '⌘V'),
            ], child: const Text('Edit')),
            MEMenubarItem(items: [item('Zoom in'), item('Zoom out')], child: const Text('View')),
          ],
        ),
      ),
    ),
  );
}
