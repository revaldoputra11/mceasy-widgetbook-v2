import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:mceasy_widget_v2/presentation/atoms/button/mceasy_button.dart';
import 'package:mceasy_widget_v2/presentation/molecules/dialog/me_dialog.dart';
import 'package:mceasy_widget_v2/presentation/molecules/dialog/me_dialog_buttons.dart';

Widget dialog(BuildContext c) {
  final title = c.knobs.string(label: 'Title', initialValue: 'Izinkan MEP mengirim notifikasi?');
  final subtitle = c.knobs.string(
      label: 'Subtitle',
      initialValue: 'Notifikasi bisa berupa peringatan, suara dan lencana pada ikon. Ini pertanyaan dari HP Anda, bukan dari MEP.');
  final showFooter = c.knobs.boolean(label: 'Show footer', initialValue: true);
  final showSecondary = c.knobs.boolean(label: 'Secondary button', initialValue: true);
  final customW = c.knobs.boolean(label: 'Custom width', initialValue: false);
  final w = c.knobs.double.slider(label: 'Width', initialValue: 320, min: 200, max: 600);
  final customH = c.knobs.boolean(label: 'Custom height', initialValue: false);
  final h = c.knobs.double.slider(label: 'Height', initialValue: 260, min: 160, max: 600);
  final align = c.knobs.object.dropdown<Alignment>(
    label: 'Alignment',
    options: const [Alignment.center, Alignment.bottomCenter, Alignment.topCenter],
    labelBuilder: (a) => a == Alignment.center ? 'center' : a == Alignment.bottomCenter ? 'bottom' : 'top',
  );
  return _DialogDemo(
    title: title,
    subtitle: subtitle,
    showFooter: showFooter,
    showSecondary: showSecondary,
    width: customW ? w : null,
    height: customH ? h : null,
    alignment: align,
  );
}

class _DialogDemo extends StatelessWidget {
  const _DialogDemo({
    required this.title,
    required this.subtitle,
    required this.showFooter,
    required this.showSecondary,
    required this.width,
    required this.height,
    required this.alignment,
  });
  final String title, subtitle;
  final bool showFooter, showSecondary;
  final double? width, height;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    Widget? footer(BuildContext ctx) => showFooter
        ? MEDialogButtons(
            outlineText: 'Jangan izinkan',
            primaryText: 'Izinkan',
            onSecondaryTap: showSecondary ? () => Navigator.of(ctx).maybePop() : null,
            onPrimaryTap: () => Navigator.of(ctx).maybePop(),
          )
        : null;
    return Center(
      child: MEButton(
        label: 'Tampilkan dialog',
        onTap: () => showMEDialog(
          context: context,
          title: title.isEmpty ? null : Text(title),
          subtitle: subtitle.isEmpty ? null : Text(subtitle),
          footer: showFooter ? Builder(builder: (ctx) => footer(ctx)!) : null,
          width: width,
          height: height,
          alignment: alignment,
        ),
      ),
    );
  }
}
