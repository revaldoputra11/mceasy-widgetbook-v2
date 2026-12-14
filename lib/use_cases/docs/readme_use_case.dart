import 'package:material_ui/material_ui.dart';
import 'package:mceasy_widget_v2/presentation/atoms/theme/mceasy_theme_data.dart';

Widget readme(BuildContext context) {
  final t = METhemeScope.of(context);
  final muted = t.textTheme.p.copyWith(color: t.colorScheme.mutedForeground, height: 1.6);

  return SingleChildScrollView(
    padding: const EdgeInsets.all(24),
    child: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Welcome to', style: muted),
            const SizedBox(height: 4),
            Text('McEasy Widget V2', style: t.textTheme.h1.copyWith(color: t.colorScheme.foreground, height: 1.1)),
            const SizedBox(height: 10),
            Text(
              'mceasy_widget_v2 is the shared Flutter UI library for all McEasy apps. Every widget is prefixed with ME, follows the brand theme automatically, and supports white-label theming at runtime. Pick a widget from the sidebar to preview it; use the Theme addon to switch brand and Light/Dark.',
              style: muted,
            ),
            const _Divider(),

            // ── 1. Using widgets ──
            const _H2('1. Using widgets'),
            const _H3('Install'),
            Text('Not on pub.dev (publish_to: none). Add it via git, or path for local development:', style: muted),
            const SizedBox(height: 8),
            const _Code('''dependencies:
  mceasy_widget_v2:
    git:
      url: <url-repo-mceasy-widget-v2>
      ref: main   # pin a tag for production'''),
            const _H3('Import'),
            Text('There is no barrel file yet. Import the widget file directly. Pattern: presentation/<level>/<folder>/<file>.dart', style: muted),
            const SizedBox(height: 8),
            const _Code('''import 'package:mceasy_widget_v2/presentation/atoms/button/mceasy_button.dart';
import 'package:mceasy_widget_v2/presentation/molecules/dialog/me_dialog.dart';'''),
            const _H3('Which widget do I use?'),
            Text('You do not need to understand atomic design. Find what you need here:', style: muted),
            const SizedBox(height: 8),
            const _Table([
              ('Text', 'METext', 'atoms/text'),
              ('Button', 'MEButton, MEIconButton', 'atoms/button'),
              ('Text input', 'MEInputField, METextarea', 'atoms/text_field'),
              ('OTP input', 'MEInputOTP', 'molecules/input_otp'),
              ('Dropdown / select', 'MESelect', 'organisms/select'),
              ('Autocomplete', 'MEAutocompleteField', 'molecules/autocomplete'),
              ('Checkbox / radio / switch / slider', 'MECheckbox, MERadio, MESwitch, MESlider', 'atoms/<name>'),
              ('Time picker', 'METimePicker, MEScrollTimePicker, METimePickerDialog', 'molecules/time_picker'),
              ('Date picker', 'see folder', 'organisms/date_picker'),
              ('Dialog', 'MEDialog', 'molecules/dialog'),
              ('Inline message', 'MEAlert', 'molecules/alert'),
              ('Toast / snackbar', 'METoast, MESonner, MESnackbar', 'molecules/toast, molecules/snackbar'),
              ('Loader / progress', 'MELoaderCircular, MELoaderLogo, MELoadingScreen, MEProgress', 'atoms/loader, atoms/progress'),
              ('Chip / badge / avatar', 'MEChip, MEBadgeLabel, MEAvatarBase', 'atoms/chip, atoms/badge, atoms/avatar'),
              ('List row', 'MEListTile, MEItem', 'molecules/list_tile, molecules/item'),
              ('Table', 'METable', 'organisms/table'),
              ('App bar / bottom nav', 'MEAppBar, MEBottomNavBar', 'molecules/appbar, molecules/bottom_nav_bar'),
              ('Tabs / steps / breadcrumb / accordion', 'METabs, METabBar, MESteps, MEBreadcrumb, MEAccordion', 'molecules/<name>'),
              ('Popover / menu', 'MEPopover, MEMenubar, MEContextMenu', 'molecules/popover, molecules/menu'),
            ]),
            const SizedBox(height: 16),
            const _Step(1, 'Find the widget in the sidebar, open it, and copy the code from the Code addon.'),
            const _Step(2, 'All parameters are in the widget constructor. Open its file to see them.'),
            const _Step(3, 'Prefer the highest-level widget that does the job (MEDialog over MEButton + METext).'),
            const _Step(4, 'Do not set colors or fonts yourself. Override only when the widget exposes a parameter (e.g. activeColor).'),
            const SizedBox(height: 8),
            const _Code('''MESwitch(
  value: isOn,
  onChanged: (v) => setState(() => isOn = v),
)'''),
            const _H3('Atoms, molecules, organisms'),
            Text('Only folder names that keep the library organized. You rarely need them to use a widget.', style: muted),
            const SizedBox(height: 8),
            const _Rule(icon: Icons.circle_outlined, label: 'atoms/', body: 'Smallest, standalone. Uses no other ME widget. MEButton, MESwitch, MEChip.'),
            const SizedBox(height: 8),
            const _Rule(icon: Icons.layers_outlined, label: 'molecules/', body: 'A few atoms combined into one function. MEDialog, METabs, MEPopover.'),
            const SizedBox(height: 8),
            const _Rule(icon: Icons.widgets_outlined, label: 'organisms/', body: 'Large and complex, with its own state. MESelect, METable.'),
            const _Divider(),

            // ── 2. Theme ──
            const _H2('2. Theme and white-label'),
            const _H3('Setup (once, at the app root)'),
            Text('Wrap the app with METhemeScope and pass METheme.light(...) to MaterialApp:', style: muted),
            const SizedBox(height: 8),
            const _Code('''import 'package:mceasy_widget_v2/presentation/atoms/theme/mceasy_theme.dart';
import 'package:mceasy_widget_v2/presentation/atoms/theme/mceasy_theme_data.dart';

final theme = METhemeFactory.fromConfig(
  METhemeConfig.fromHex(
    primaryColor: '#C0392B',
    secondaryColor: '#E74C3C',
    fontColor: '#2C3E50',
  ),
);

METhemeScope(
  data: theme,
  child: MaterialApp(
    theme: METheme.light(theme),
    home: const MyApp(),
  ),
);'''),
            const _Rule(icon: Icons.info_outline, label: 'Good to know', body: 'Without METhemeScope, widgets fall back to METhemeFactory.defaultTheme. METhemeConfig needs only 3 colors; shade, border, muted, etc. are computed. Dark mode: METhemeFactory.fromConfig(config, dark: true) and METheme.dark(theme).'),
            const _H3('White-label (inject the brand at runtime)'),
            Text('After login, fetch the config from the API and rebuild METhemeScope. All widgets render in the customer brand with no widget-level changes.', style: muted),
            const SizedBox(height: 8),
            const _Code('''final config = METhemeConfig.fromHex(
  primaryColor: response.primaryColor,     // e.g. "#C0392B"
  secondaryColor: response.secondaryColor, // e.g. "#E74C3C"
  fontColor: response.fontColor,           // e.g. "#2C3E50"
);
final theme = METhemeFactory.fromConfig(config);

return METhemeScope(
  data: theme,
  child: MaterialApp(theme: METheme.light(theme), home: const MyApp()),
);'''),
            const _H3('Reading the theme in your code'),
            const _Code('''final theme = METhemeScope.of(context);
final cs = theme.colorScheme;   // MEColorScheme
final tt = theme.textTheme;     // METextTheme'''),
            Text('Color tokens (each background has a ...Foreground pair):', style: muted),
            const SizedBox(height: 8),
            const _Code('''cs.primary / cs.primaryForeground     // brand primary, text on it
cs.secondary / cs.secondaryForeground // brand secondary
cs.background / cs.foreground         // page background, main text
cs.card / cs.cardForeground           // card and sheet surfaces
cs.muted / cs.mutedForeground         // subtle background, secondary text
cs.destructive                        // error / danger
cs.border  cs.input  cs.ring          // outlines, fields, focus
Pallets.of(context)                   // extra palette (status, badge)'''),
            Text('Text style tokens, plus theme.radius and theme.disabledOpacity:', style: muted),
            const SizedBox(height: 8),
            const _Code('tt.h1  tt.h2  tt.h3  tt.h4  tt.p  tt.small  tt.muted  tt.lead  tt.large  tt.label  tt.caption'),
            const _Divider(),

            // ── 3. Contributing ──
            const _H2('3. Contributing'),
            const _Rule(isError: true, icon: Icons.block, label: 'NEVER hardcode a string', body: "Every user-facing text (label, hint, placeholder, error, tooltip, semantic label) comes in through constructor parameters. Wrong: Text('Cancel'). Right: Text(cancelLabel)."),
            const SizedBox(height: 8),
            const _Rule(isError: true, icon: Icons.block, label: 'NEVER hardcode a color', body: 'Use METhemeScope.of(context).colorScheme or Pallets.of(context). Color(0xFF...) and Colors.xxx break white-labeling. Only neutral scrim/shadow is allowed, with a one-line comment.'),
            const SizedBox(height: 8),
            const _Rule(isError: true, icon: Icons.block, label: 'NEVER hardcode a font size or TextStyle', body: 'Use theme.textTheme.xxx then copyWith. Raw TextStyle(fontSize: 18) bypasses the token system.'),
            const SizedBox(height: 8),
            const _Rule(isError: true, icon: Icons.block, label: 'NEVER use loose radius or opacity numbers', body: 'Radius and disabled opacity come from METhemeData (radius, disabledOpacity).'),
            const SizedBox(height: 8),
            const _Rule(icon: Icons.check_circle_outline, label: 'DO follow naming and level', body: 'Public classes prefixed ME, files me_<name>.dart, placed in the right level. Dependencies go one way: an atom never imports a molecule or organism.'),
            const SizedBox(height: 8),
            const _Rule(icon: Icons.check_circle_outline, label: 'DO support accessibility', body: 'Interactive widgets use Semantics and show a clear disabled state.'),
            const SizedBox(height: 8),
            const _Rule(icon: Icons.check_circle_outline, label: 'DO avoid new dependencies', body: 'Not for a few lines of code. If unavoidable, justify it in the PR and note it in the CHANGELOG.'),
            const SizedBox(height: 8),
            const _Rule(icon: Icons.check_circle_outline, label: 'DO check every brand and dark mode', body: 'Switch the Theme addon before merging. Wrong appearance in any brand means a hardcoded value.'),
            const _H3('Correct pattern'),
            const _Code('''class MEExample extends StatelessWidget {
  const MEExample({super.key, required this.label});
  final String label;                     // ✅ text from the caller

  @override
  Widget build(BuildContext context) {
    final theme = METhemeScope.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.card,    // ✅ color token
        borderRadius: theme.radius,       // ✅ radius token
        border: Border.all(color: theme.colorScheme.border),
      ),
      child: Text(
        label,
        style: theme.textTheme.p.copyWith(color: theme.colorScheme.cardForeground), // ✅ text token
      ),
    );
  }
}'''),
            const _H3('Creating a new widget'),
            const _Step(1, 'Pick the level. Needs another ME widget? No: atom. 1-2 atoms: molecule. Many parts with own state: organism.'),
            const _Step(2, 'Create lib/presentation/<level>/<name>/me_<name>.dart.'),
            const _Step(3, 'For extensive styling, add <name>_theme.dart in atoms/theme/components/ and register it like the others.'),
            const _Step(4, 'Add tests in test/: render, main interaction, disabled, plus a different-brand METhemeScope if it uses colors.'),
            const _Step(5, 'Add it to tool/theme_preview.dart and add a use case in this Widgetbook.'),
            const _Step(6, 'Update CHANGELOG.md, then run flutter analyze and flutter test. Both must be clean.'),
            const _H3('Quick check before a PR'),
            const _Code('grep -nE "Color\\(0x|Colors\\.|Text\\(\'|TextStyle\\(" lib/presentation/<your-path>'),
            Text('A hit is not automatically wrong (e.g. Colors.transparent), but you must be able to explain each one.', style: muted),
            const _H3('Commits'),
            const _Code('feat(toast): ...   fix(select): ...   feat: ...'),
            const SizedBox(height: 32),
          ],
        ),
      ),
    ),
  );
}

// ─── Private widgets ───

class _H2 extends StatelessWidget {
  const _H2(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    final t = METhemeScope.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(text, style: t.textTheme.h3.copyWith(color: t.colorScheme.foreground)),
    );
  }
}

class _H3 extends StatelessWidget {
  const _H3(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    final t = METhemeScope.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 8),
      child: Text(text, style: t.textTheme.large.copyWith(color: t.colorScheme.foreground)),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Container(height: 1, color: METhemeScope.of(context).colorScheme.border),
      );
}

class _Code extends StatelessWidget {
  const _Code(this.code);
  final String code;

  @override
  Widget build(BuildContext context) {
    final t = METhemeScope.of(context);
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: t.colorScheme.muted,
        borderRadius: t.radius,
        border: Border.all(color: t.colorScheme.border),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SelectableText(
          code,
          style: t.textTheme.small.copyWith(fontFamily: 'monospace', height: 1.6, color: t.colorScheme.foreground),
        ),
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step(this.number, this.text);
  final int number;
  final String text;

  @override
  Widget build(BuildContext context) {
    final t = METhemeScope.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 22,
            height: 22,
            margin: const EdgeInsets.only(right: 10, top: 1),
            decoration: BoxDecoration(color: t.colorScheme.primary, shape: BoxShape.circle),
            alignment: Alignment.center,
            child: Text('$number', style: t.textTheme.caption.copyWith(color: t.colorScheme.primaryForeground, fontWeight: FontWeight.w700)),
          ),
          Expanded(child: Text(text, style: t.textTheme.p.copyWith(color: t.colorScheme.mutedForeground, height: 1.5))),
        ],
      ),
    );
  }
}

class _Rule extends StatelessWidget {
  const _Rule({required this.icon, required this.label, required this.body, this.isError = false});
  final IconData icon;
  final String label;
  final String body;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    final t = METhemeScope.of(context);
    final color = isError ? t.colorScheme.destructive : t.colorScheme.primary;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: t.radius,
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: t.textTheme.small.copyWith(fontWeight: FontWeight.w600, color: color)),
                const SizedBox(height: 2),
                Text(body, style: t.textTheme.small.copyWith(color: t.colorScheme.mutedForeground, height: 1.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// need → widget → folder rows; stacked so long widget lists wrap instead of overflowing.
class _Table extends StatelessWidget {
  const _Table(this.rows);
  final List<(String, String, String)> rows;

  @override
  Widget build(BuildContext context) {
    final t = METhemeScope.of(context);
    final cs = t.colorScheme;
    return Container(
      decoration: BoxDecoration(border: Border.all(color: cs.border), borderRadius: t.radius),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          for (var i = 0; i < rows.length; i++)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                border: i == 0 ? null : Border(top: BorderSide(color: cs.border)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(rows[i].$1, style: t.textTheme.small.copyWith(color: cs.mutedForeground)),
                  const SizedBox(height: 2),
                  SelectableText(rows[i].$2, style: t.textTheme.small.copyWith(color: cs.foreground, fontWeight: FontWeight.w600)),
                  SelectableText(rows[i].$3, style: t.textTheme.caption.copyWith(color: cs.primary, fontFamily: 'monospace')),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
