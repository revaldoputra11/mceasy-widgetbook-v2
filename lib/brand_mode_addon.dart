import 'package:material_ui/material_ui.dart';
import 'package:mceasy_widget_v2/presentation/atoms/theme/mceasy_theme.dart';
import 'package:mceasy_widget_v2/presentation/atoms/theme/mceasy_theme_data.dart';
import 'package:widgetbook/widgetbook.dart';

METhemeConfig _brand(String p, String s, String f) =>
    METhemeConfig.fromHex(primaryColor: p, secondaryColor: s, fontColor: f);

final kBrands = <String, METhemeConfig>{
  'Default': METhemeFactory.defaultConfig,
  'A (Red)': _brand('#C0392B', '#E74C3C', '#2C3E50'),
  'B (Green)': _brand('#137C55', '#429677', '#01133D'),
  'C (Purple)': _brand('#6B3FA8', '#8F49DE', '#01133D'),
  'D (Orange)': _brand('#FF8A00', '#FFA133', '#01133D'),
};

/// Brand dan mode (Light/Dark) sebagai dua dropdown terpisah → semua kombinasi brand × mode.
class BrandModeAddon extends WidgetbookAddon<({String brand, bool dark})> {
  BrandModeAddon() : super(name: 'Theme');

  static const _modes = ['Light', 'Dark'];

  @override
  List<Field> get fields => [
    ObjectDropdownField<String>(
      name: 'brand',
      values: kBrands.keys.toList(),
      initialValue: kBrands.keys.first,
    ),
    ObjectDropdownField<String>(
      name: 'mode',
      values: _modes,
      initialValue: _modes.first,
    ),
  ];

  @override
  ({String brand, bool dark}) valueFromQueryGroup(Map<String, String> group) =>
      (
        brand: valueOf<String>('brand', group)!,
        dark: valueOf<String>('mode', group) == 'Dark',
      );

  @override
  Widget buildUseCase(
    BuildContext context,
    Widget child,
    ({String brand, bool dark}) setting,
  ) {
    final theme = METhemeFactory.fromConfig(
      kBrands[setting.brand]!,
      dark: setting.dark,
    );
    // Widgetbook.material memakai MaterialApp bawaan Flutter; widget material_ui butuh MaterialLocalizations miliknya sendiri.
    return Localizations.override(
      context: context,
      delegates: const [
        DefaultMaterialLocalizations.delegate,
        DefaultWidgetsLocalizations.delegate,
      ],
      child: METhemeScope(
        data: theme,
        child: Theme(
          data: setting.dark ? METheme.dark(theme) : METheme.light(theme),
          child: Scaffold(
            backgroundColor: theme.colorScheme.background,
            body: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
