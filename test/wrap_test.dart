import 'package:flutter_test/flutter_test.dart';
import 'package:mceasy_widgetbook/code_addon.dart';

void main() {
  test('wrapCode: baris panjang dipotong dengan indent menggantung', () {
    const code = "import 'package:mceasy_widget_v2/presentation/atoms/button/me_icon_button.dart';\n\n"
        "MEIconButton(\n  icon: Icons.add,\n  tooltip: 'Primary tooltip text here and more',\n)";
    final out = wrapCode(code, 40);
    for (final l in out.split('\n')) {
      expect(l.length <= 40, true, reason: l);
    }
    expect(out.replaceAll(RegExp(r'\s+'), ''), code.replaceAll(RegExp(r'\s+'), ''));
    // ignore: avoid_print
    print(out);
  });
}
