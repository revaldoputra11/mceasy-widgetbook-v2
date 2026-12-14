# McEasy Widget (`mceasy_widget_v2`)

Flutter widget library for all McEasy apps. Every widget is prefixed with `ME` (`MEButton`, `MESwitch`, `MESelect`), follows the brand theme automatically, and supports white-label theming at runtime.

**This catalog** (Widgetbook) lets you preview every widget. Use the **Theme** addon on the right to switch brand and Light/Dark, and the **Code** addon to copy usage.

---

## 1. Using widgets

### Install

`mceasy_widget_v2` is not on pub.dev (`publish_to: none`). Add it via git (or path for local development):

```yaml
dependencies:
  mceasy_widget_v2:
    git:
      url: <url-repo-mceasy-widget-v2>
      ref: main   # pin a tag for production
```

The GothamPro font is bundled by the package. No extra font setup is needed.

### Import

There is no barrel file yet. Import the widget file directly:

```dart
import 'package:mceasy_widget_v2/presentation/atoms/button/mceasy_button.dart';
import 'package:mceasy_widget_v2/presentation/molecules/dialog/me_dialog.dart';
```

Path pattern: `presentation/<level>/<folder>/<file>.dart`.

### "Which widget do I use?"

You do not need to understand atomic design to pick a widget. Find what you need in this table (the sidebar categories on the left match it):

| I need... | Use | Import from |
|---|---|---|
| Text with McEasy typography | `METext` | `atoms/text/mceasy_text.dart` |
| A button | `MEButton`, `MEIconButton` | `atoms/button/mceasy_button.dart`, `atoms/button/me_icon_button.dart` |
| Text input / multiline | `MEInputField`, `METextarea` | `atoms/text_field/` |
| OTP input | `MEInputOTP` | `molecules/input_otp/me_input_otp.dart` |
| Dropdown / select | `MESelect` | `organisms/select/me_select.dart` |
| Autocomplete | `MEAutocompleteField` | `molecules/autocomplete/me_autocomplete_field.dart` |
| Checkbox / radio / switch / slider | `MECheckbox`, `MERadio`, `MESwitch`, `MESlider` | `atoms/<name>/me_<name>.dart` |
| Time picker | `METimePicker`, `MEScrollTimePicker`, `METimePickerDialog` | `molecules/time_picker/` |
| Date picker | see `organisms/date_picker/` | `organisms/date_picker/` |
| Dialog / popup | `MEDialog` | `molecules/dialog/me_dialog.dart` |
| Inline message | `MEAlert` | `molecules/alert/me_alert.dart` |
| Toast / snackbar | `METoast`, `MESonner`, `MESnackbar` | `molecules/toast/`, `molecules/snackbar/` |
| Loading indicator | `MELoaderCircular`, `MELoaderLogo`, `MELoadingScreen` | `atoms/loader/`, `organisms/loader/` |
| Progress bar | `MEProgress` | `atoms/progress/me_progress.dart` |
| Chip / badge / avatar | `MEChip`, `MEBadgeLabel`, `MEAvatarBase` | `atoms/chip/`, `atoms/badge/`, `atoms/avatar/` |
| List row | `MEListTile`, `MEItem` | `molecules/list_tile/`, `molecules/item/` |
| Table | `METable` | `organisms/table/me_table.dart` |
| App bar / bottom nav | `MEAppBar`, `MEBottomNavBar` | `molecules/appbar/`, `molecules/bottom_nav_bar/` |
| Tabs / steps / breadcrumb / accordion | `METabs`, `METabBar`, `MESteps`, `MEBreadcrumb`, `MEAccordion` | `molecules/<name>/me_<name>.dart` |
| Popover / menu | `MEPopover`, `MEMenubar`, `MEContextMenu` | `molecules/popover/`, `molecules/menu/` |

Rules of thumb:

1. Find the widget in the sidebar, open it, and copy the code from the **Code** addon.
2. All parameters are in the widget's constructor. Open its file to see them.
3. Prefer the highest-level widget that does the job (`MEDialog` over building one from `MEButton` + `METext`).
4. Do not set colors or fonts yourself. Widgets read them from the theme (see section 2). Override only when a widget exposes a parameter for it (e.g. `activeColor`).

Example:

```dart
MESwitch(
  value: isOn,
  onChanged: (v) => setState(() => isOn = v),
)
```

### What are atoms, molecules, organisms?

Only folder names, used to keep the library organized. You rarely need this to *use* a widget.

| Level | Meaning | Examples |
|---|---|---|
| `atoms/` | Smallest, standalone. Uses no other `ME` widget | `MEButton`, `MESwitch`, `MEChip` |
| `molecules/` | A few atoms combined into one function | `MEDialog`, `METabs`, `MEPopover` |
| `organisms/` | Large, complex, has its own state | `MESelect`, `METable` |

---

## 2. Theme and white-label

### Setup (once, at the app root)

Wrap the app with `METhemeScope` **and** pass `METheme.light(...)` to `MaterialApp`:

```dart
import 'package:mceasy_widget_v2/presentation/atoms/theme/mceasy_theme.dart';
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
);
```

- Without `METhemeScope`, widgets fall back to `METhemeFactory.defaultTheme`.
- `METhemeConfig` needs only 3 colors (primary, secondary, font). Shade, border, muted, etc. are computed for you.
- Dark mode: `METhemeFactory.fromConfig(config, dark: true)` and `METheme.dark(theme)`. Brand colors stay, other slots turn dark.

### White-label (inject the brand at runtime)

After your app fetches the white-label config from the API, build the theme from it and rebuild `METhemeScope`:

```dart
// API returns hex strings, e.g. "#0D4491"
final config = METhemeConfig.fromHex(
  primaryColor: response.data.primaryColor,
  secondaryColor: response.data.secondaryColor,
  fontColor: response.data.fontColor,
);
final theme = METhemeFactory.fromConfig(config);

return METhemeScope(
  data: theme,
  child: MaterialApp(theme: METheme.light(theme), home: const MyApp()),
);
```

Every widget uses the new brand automatically. No per-screen work. Check your brand in this catalog with the **Theme** addon (Default, A to D, Light/Dark).

### Reading the theme in your own code

```dart
final theme = METhemeScope.of(context);   // METhemeData
final colors = theme.colorScheme;         // MEColorScheme
final text = theme.textTheme;             // METextTheme
```

| Token | What | Where |
|---|---|---|
| Colors | 20 slots: `background`, `foreground`, `card`, `popover`, `primary`, `secondary`, `muted`, `accent`, `destructive`, `border`, `input`, `ring`, `selection`, each with a `...Foreground` | `theme.colorScheme` |
| Typography | `h1`, `h2`, `h3`, `h4`, `lead`, `p`, `large`, `small`, `muted`, `label`, `caption`, ... | `theme.textTheme` |
| Palette | Extra colors outside the slots (status, badge). Brand shades follow the brand | `Pallets.of(context)` |
| Other | `radius`, `disabledOpacity` | `METhemeData` |

Pairing rule: a background is paired with its foreground. If the background is `primary`, the text/icon on it is `primaryForeground`, never fixed black/white.

---

## 3. Contributing

### Mandatory rules

1. **No hardcoded strings.** Every user-facing text (labels, hints, placeholders, errors, tooltips, semantic labels) comes in through constructor parameters. A widget owns no text.
   Wrong: `Text('Cancel')`. Right: `Text(cancelLabel)`.
2. **No hardcoded colors.** Use `METhemeScope.of(context).colorScheme` or `Pallets.of(context)`. `Color(0xFF...)` and `Colors.xxx` are forbidden for visible colors. Only neutral scrim/shadow is allowed, with a one-line comment explaining why. Need a color with no slot? Add it to the theme.
3. **No hardcoded font size/style.** No raw `TextStyle(fontSize: ...)`. Use `theme.textTheme.xxx` then `copyWith`.
4. **Radius and disabled opacity** come from `METhemeData` (`radius`, `disabledOpacity`), not loose numbers.
5. **Naming:** public classes prefixed `ME`, files `me_<name>.dart`, placed at the right level.
6. **Accessibility:** interactive widgets use `Semantics` and show a clear disabled state.
7. **No new dependencies** for a few lines of code. If unavoidable, justify it in the PR and note it in the CHANGELOG.

A correct widget:

```dart
class MEExample extends StatelessWidget {
  const MEExample({super.key, required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = METhemeScope.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.card,
        borderRadius: theme.radius,
        border: Border.all(color: theme.colorScheme.border),
      ),
      child: Text(
        label,
        style: theme.textTheme.p.copyWith(color: theme.colorScheme.cardForeground),
      ),
    );
  }
}
```

### Creating a new widget

1. Pick the level. Does it need another `ME` widget to be complete? No: atom. 1-2 atoms: molecule. Many parts with own state: organism. Dependencies go one way only (an atom must not import a molecule/organism).
2. Create `lib/presentation/<level>/<name>/me_<name>.dart`.
3. If styling is extensive, add `<name>_theme.dart` in `atoms/theme/components/` and register it like the existing ones.
4. Follow the rules above.
5. Add tests in `test/` (render, main interaction, disabled, plus a different-brand `METhemeScope` if it uses colors).
6. Add it to `tool/theme_preview.dart`, and add a use case in this Widgetbook.
7. Update `CHANGELOG.md`.
8. Run `flutter analyze` and `flutter test`. Both must be clean.

### Quick check before a PR

```bash
grep -nE "Color\(0x|Colors\.|Text\('|TextStyle\(" lib/presentation/<your-path>
```

A hit is not automatically wrong (e.g. `Colors.transparent`), but you must be able to explain each one.

### Commits

Conventional commits: `feat(toast): ...`, `fix(select): ...`, `feat: ...`.
