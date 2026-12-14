import 'package:material_ui/material_ui.dart';
import 'package:mceasy_widget_v2/presentation/atoms/button/mceasy_button.dart';
import 'package:mceasy_widget_v2/presentation/molecules/popover/me_popover.dart';

Widget popover(BuildContext c) => const SizedBox(height: 140, child: _PopoverDemo());

class _PopoverDemo extends StatefulWidget {
  const _PopoverDemo();
  @override
  State<_PopoverDemo> createState() => _PopoverDemoState();
}

class _PopoverDemoState extends State<_PopoverDemo> {
  final _c = MEPopoverController();
  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Align(
        alignment: Alignment.topCenter,
        child: MEPopover(
          controller: _c,
          popover: (_) => const Text('Isi popover'),
          child: MEButton(label: 'Buka popover', onTap: _c.toggle),
        ),
      );
}
