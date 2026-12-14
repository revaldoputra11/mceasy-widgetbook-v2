import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:mceasy_widget_v2/presentation/atoms/button/mceasy_button.dart';
import 'package:mceasy_widget_v2/presentation/molecules/toast/me_sonner.dart';
import 'package:mceasy_widget_v2/presentation/molecules/toast/me_toast.dart';
import '../shared/screen.dart';
import '../shared/toast_alignments.dart';

Widget sonner(BuildContext c) {
  final title = c.knobs.string(label: 'Title', initialValue: 'Event created');
  final description = c.knobs.string(label: 'Description', initialValue: 'Monday, January 3rd at 6:00pm');
  final alignment = c.knobs.object.dropdown<String>(label: 'Alignment', options: toastAlignments.keys.toList());
  final visible = c.knobs.int.slider(label: 'Visible toasts', initialValue: 3, min: 1, max: 5);
  final seconds = c.knobs.int.slider(label: 'Duration (s)', initialValue: 5, min: 1, max: 10);
  return screen(
    c,
    MESonner(
      alignment: toastAlignments[alignment],
      visibleToastsAmount: visible,
      child: Builder(
        builder: (ctx) {
          final t = title.isEmpty ? null : Text(title);
          final d = description.isEmpty ? null : Text(description);
          return Center(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              MEButton(
                label: 'Show Toast',
                onTap: () => MESonner.of(ctx).show(METoast(title: t, description: d, duration: Duration(seconds: seconds))),
              ),
              const SizedBox(height: 12),
              MEButton(
                label: 'Show Error Toast',
                onTap: () => MESonner.of(ctx).show(METoast.destructive(
                    title: const Text('Something went wrong'),
                    description: const Text('Please try again.'),
                    duration: Duration(seconds: seconds))),
              ),
            ]),
          );
        },
      ),
    ),
  );
}
