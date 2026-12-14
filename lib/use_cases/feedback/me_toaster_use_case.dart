import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:mceasy_widget_v2/presentation/atoms/button/mceasy_button.dart';
import 'package:mceasy_widget_v2/presentation/molecules/toast/me_toast.dart';
import '../shared/screen.dart';
import '../shared/toast_alignments.dart';

Widget toaster(BuildContext c) {
  final title = c.knobs.string(label: 'Title', initialValue: 'Scheduled: Catch up');
  final description = c.knobs.string(label: 'Description', initialValue: 'Friday, February 10, 2023 at 5:57 PM');
  final alignment = c.knobs.object.dropdown<String>(label: 'Alignment', options: toastAlignments.keys.toList());
  final seconds = c.knobs.int.slider(label: 'Duration (s)', initialValue: 5, min: 1, max: 10);
  final withAction = c.knobs.boolean(label: 'Show action', initialValue: false);
  final closeOnlyOnHover = c.knobs.boolean(label: 'Close icon only on hover', initialValue: true);
  return screen(
    c,
    METoaster(
      child: Builder(
        builder: (ctx) {
          Widget? action() => withAction ? MEButton.outline(label: 'Undo', onTap: () {}) : null;
          void show({bool error = false}) {
            final t = title.isEmpty ? null : Text(title);
            final d = description.isEmpty ? null : Text(description);
            final toast = error
                ? METoast.destructive(
                    title: t, description: d, action: action(), alignment: toastAlignments[alignment],
                    duration: Duration(seconds: seconds), showCloseIconOnlyWhenHovered: closeOnlyOnHover)
                : METoast(
                    title: t, description: d, action: action(), alignment: toastAlignments[alignment],
                    duration: Duration(seconds: seconds), showCloseIconOnlyWhenHovered: closeOnlyOnHover);
            METoaster.of(ctx).show(toast);
          }

          return Center(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              MEButton(label: 'Show Toast', onTap: show),
              const SizedBox(height: 12),
              MEButton(label: 'Show Error Toast', onTap: () => show(error: true)),
            ]),
          );
        },
      ),
    ),
  );
}
