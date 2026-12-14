import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:mceasy_widget_v2/presentation/molecules/appbar/me_appbar.dart';
import '../shared/screen.dart';

Widget appBar(BuildContext c) {
  final title = c.knobs.string(label: 'Title', initialValue: 'Dashboard');
  final subtitle = c.knobs.string(label: 'Subtitle', initialValue: '');
  final showLeading = c.knobs.boolean(label: 'Show leading', initialValue: false);
  final showTrailing = c.knobs.boolean(label: 'Show trailing', initialValue: false);
  final showActions = c.knobs.boolean(label: 'Show actions', initialValue: false);
  return screen(
    c,
    Scaffold(
      appBar: MEAppBar(
        title: title,
        subtitle: subtitle.isEmpty ? null : subtitle,
        leading: showLeading ? IconButton(icon: const Icon(Icons.arrow_back), onPressed: () {}) : null,
        trailing: showTrailing ? IconButton(icon: const Icon(Icons.notifications_outlined), onPressed: () {}) : null,
        actions: showActions
            ? [
                IconButton(icon: const Icon(Icons.search), onPressed: () {}),
                IconButton(icon: const Icon(Icons.filter_list), onPressed: () {}),
              ]
            : null,
      ),
      body: const SizedBox.shrink(),
    ),
  );
}
