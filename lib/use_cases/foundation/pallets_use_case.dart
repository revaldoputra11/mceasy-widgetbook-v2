import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:mceasy_widget_v2/presentation/atoms/theme/mceasy_palette.dart';

Widget pallets(BuildContext c) => const _Pallets();

const _groups = <(String, List<(String, Color)>)>[
    ('Primary Blue', [('primaryBlue100', MEPalette.primaryBlue100), ('primaryBlue80', MEPalette.primaryBlue80), ('primaryBlue60', MEPalette.primaryBlue60), ('primaryBlue40', MEPalette.primaryBlue40), ('primaryBlue20', MEPalette.primaryBlue20), ('primaryBlue10', MEPalette.primaryBlue10)]),
    ('Secondary Blue', [('secondaryBlue100', MEPalette.secondaryBlue100), ('secondaryBlue80', MEPalette.secondaryBlue80), ('secondaryBlue60', MEPalette.secondaryBlue60), ('secondaryBlue40', MEPalette.secondaryBlue40), ('secondaryBlue10', MEPalette.secondaryBlue10)]),
    ('Navy', [('navy100', MEPalette.navy100), ('navy80', MEPalette.navy80), ('navy60', MEPalette.navy60), ('navy40', MEPalette.navy40), ('navy10', MEPalette.navy10), ('navy5', MEPalette.navy5)]),
    ('Red', [('red100', MEPalette.red100), ('red80', MEPalette.red80), ('red60', MEPalette.red60), ('red40', MEPalette.red40), ('red10', MEPalette.red10), ('red5', MEPalette.red5)]),
    ('Yellow', [('yellow100', MEPalette.yellow100), ('yellow80', MEPalette.yellow80), ('yellow60', MEPalette.yellow60), ('yellow40', MEPalette.yellow40), ('yellow10', MEPalette.yellow10)]),
    ('Green', [('green100', MEPalette.green100), ('green80', MEPalette.green80), ('green60', MEPalette.green60), ('green40', MEPalette.green40), ('green10', MEPalette.green10)]),
    ('Pink', [('pink100', MEPalette.pink100), ('pink80', MEPalette.pink80), ('pink60', MEPalette.pink60), ('pink40', MEPalette.pink40), ('pink10', MEPalette.pink10)]),
    ('Purple', [('purple100', MEPalette.purple100), ('purple80', MEPalette.purple80), ('purple60', MEPalette.purple60), ('purple40', MEPalette.purple40), ('purple10', MEPalette.purple10)]),
    ('Cyan', [('cyan100', MEPalette.cyan100), ('cyan80', MEPalette.cyan80), ('cyan60', MEPalette.cyan60), ('cyan40', MEPalette.cyan40), ('cyan10', MEPalette.cyan10)]),
    ('Teal', [('teal100', MEPalette.teal100), ('teal80', MEPalette.teal80), ('teal60', MEPalette.teal60), ('teal40', MEPalette.teal40), ('teal10', MEPalette.teal10)]),
    ('Violet', [('violet100', MEPalette.violet100), ('violet80', MEPalette.violet80), ('violet60', MEPalette.violet60), ('violet40', MEPalette.violet40), ('violet10', MEPalette.violet10)]),
    ('Background', [('background', MEPalette.background)]),
    ('Background Dark', [('backgroundDark', MEPalette.backgroundDark)]),
    ('Light Blue', [('lightBlue', MEPalette.lightBlue)]),
    ('White', [('white', MEPalette.white)]),
    ('Black', [('black', MEPalette.black)]),
  ];

String _hex(Color color) {
  final argb = color.toARGB32().toRadixString(16).padLeft(8, '0').toUpperCase();
  return argb.startsWith('FF') ? '#${argb.substring(2)}' : '#$argb';
}

class _Pallets extends StatelessWidget {
  const _Pallets();

  Future<void> _copy(BuildContext context, String name, Color color) async {
    final text = '$name ${_hex(color)}';
    await Clipboard.setData(ClipboardData(text: text));
    if (!context.mounted) return;
    ScaffoldMessenger.maybeOf(context)
      ?..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('Disalin ke clipboard: $text'), duration: const Duration(seconds: 2)));
  }

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      for (final (group, swatches) in _groups) ...[
        Text(group, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        Wrap(spacing: 12, runSpacing: 12, children: [
          for (final (name, color) in swatches) _Swatch(name, color, onTap: () => _copy(context, name, color)),
        ]),
        const SizedBox(height: 20),
      ],
    ]);
  }
}

class _Swatch extends StatelessWidget {
  const _Swatch(this.name, this.color, {required this.onTap});
  final String name;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hex = _hex(color);
    final light = color.computeLuminance() > .5;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
      width: 130,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          height: 56,
          alignment: Alignment.bottomRight,
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(8), border: Border.all(color: MEPalette.navy10)),
          child: Text(hex, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: light ? Colors.black87 : Colors.white)),
        ),
        const SizedBox(height: 4),
        Text(name, style: const TextStyle(fontSize: 12)),
      ]),
    ));
  }
}
