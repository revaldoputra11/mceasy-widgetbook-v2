import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:widgetbook/widgetbook.dart';

/// Section "Code" di tab Addons: snippet pemakaian widget yang sedang dibuka + tombol Copy.
/// shortcut: bukan tab terpisah (tab Knobs/Addons ditulis keras di package widgetbook), pindahkan bila package di-fork.
class CodeAddon extends WidgetbookAddon<String> {
  CodeAddon() : super(name: 'Code');

  @override
  List<Field> get fields => [_CodeField()];

  @override
  String valueFromQueryGroup(Map<String, String> group) => '';
}

class _CodeField extends Field<String> {
  _CodeField()
      : super(
          name: 'snippet',
          type: FieldType.string,
          initialValue: '',
          defaultValue: '',
          codec: FieldCodec(toParam: (v) => v, toValue: (p) => p),
        );

  @override
  Widget toWidget(BuildContext context, String group, String? value) {
    final state = WidgetbookState.of(context);
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) => _CodeView(path: state.path ?? '', knobs: FieldCodec.decodeQueryGroup(state.queryParams['knobs'])),
    );
  }
}

String? _snippetFor(String path, Map<String, String> knobs) {
  final p = Uri.decodeComponent(path).toLowerCase();
  bool match(String k) => p.contains('/${k.toLowerCase()}/') || p.endsWith('/${k.toLowerCase()}');
  for (final e in kDynamicSnippets.entries) {
    if (match(e.key)) return e.value(CodeKnobs(knobs));
  }
  for (final e in kCodeSnippets.entries) {
    if (match(e.key)) return e.value;
  }
  return null;
}

class _CodeView extends StatelessWidget {
  const _CodeView({required this.path, required this.knobs});
  final String path;
  final Map<String, String> knobs;

  @override
  Widget build(BuildContext context) {
    final code = _snippetFor(path, knobs);
    if (code == null) return const Text('Pilih widget untuk melihat contoh kodenya.');
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Align(
        alignment: Alignment.centerRight,
        child: TextButton.icon(
          icon: const Icon(Icons.copy, size: 16),
          label: const Text('Copy'),
          onPressed: () {
            Clipboard.setData(ClipboardData(text: code));
            ScaffoldMessenger.maybeOf(context)?.showSnackBar(const SnackBar(content: Text('Kode disalin'), duration: Duration(seconds: 1)));
          },
        ),
      ),
      Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.circular(8)),
        child: LayoutBuilder(builder: (context, c) {
          const style = TextStyle(fontFamily: 'monospace', fontSize: 12, height: 1.4);
          // monospace ≈ 0.6em per karakter
          final cols = (c.maxWidth / (style.fontSize! * 0.6)).floor().clamp(20, 200);
          return SelectableText(wrapCode(code, cols), style: style);
        }),
      ),
    ]);
  }
}

/// Bungkus baris yang lebih panjang dari [cols] dengan indentasi menggantung
/// (+4 spasi), memutus setelah `,` `(` `/` atau spasi agar tetap terbaca.
String wrapCode(String code, int cols) {
  final out = <String>[];
  for (final line in code.split('\n')) {
    var rest = line;
    final indent = RegExp(r'^ *').firstMatch(line)!.group(0)!;
    while (rest.length > cols) {
      var cut = -1;
      for (var i = cols; i > indent.length + 8; i--) {
        final ch = rest[i - 1];
        if (ch == ',' || ch == '(' || ch == '/' || ch == ' ') {
          cut = i;
          break;
        }
      }
      if (cut == -1) cut = cols;
      out.add(rest.substring(0, cut).trimRight());
      rest = '$indent    ${rest.substring(cut).trimLeft()}';
    }
    out.add(rest);
  }
  return out.join('\n');
}

/// Kunci = nama komponen di sidebar.
final Map<String, String> kCodeSnippets = {
  'Pallets': r"""import 'package:mceasy_widget_v2/presentation/atoms/theme/mceasy_colors.dart';
import 'package:mceasy_widget_v2/presentation/atoms/theme/mceasy_palette.dart';

// Mengikuti brand (METhemeScope)
final primary = Pallets.of(context).primaryBlue100;
// Statis, tidak bergantung brand
const navy = Pallets.navy80;
const raw = MEPalette.red100;""",
  'METext': r"""import 'package:mceasy_widget_v2/presentation/atoms/text/mceasy_text.dart';
import 'package:mceasy_widget_v2/presentation/atoms/text/mceasy_text_type.dart';

METext(text: 'Halo dunia', type: METextType.p)""",
  'MEIconButton': r"""import 'package:mceasy_widget_v2/presentation/atoms/button/me_icon_button.dart';

MEIconButton(
  icon: Icons.add,
  onPressed: () {},
  tooltip: 'Primary',
)

// Varian lain: .secondary, .outline, .ghost, .destructive
MEIconButton.outline(
  icon: Icons.share,
  onPressed: () {},
)

// Parameter opsional
MEIconButton(
  icon: Icons.notifications_outlined,
  variant: MEIconButtonVariant.primary,
  size: 40,
  iconSize: 18,
  iconColor: null,
  backgroundColor: null,
  borderColor: null,
  enabled: true,
  onPressed: () {},
)""",
  'METextarea': r"""import 'package:mceasy_widget_v2/presentation/atoms/text_field/me_textarea.dart';

const METextarea(hint: 'Tulis catatan', maxLength: 200)""",
  'MEInputOTP': r"""import 'package:mceasy_widget_v2/presentation/molecules/input_otp/me_input_otp.dart';

const MEInputOTP(length: 6, groupSize: 3)""",
  'MEAutocompleteField': r"""import 'package:mceasy_widget_v2/presentation/molecules/autocomplete/me_autocomplete_field.dart';

MEAutocompleteField<String>(
  options: const ['Beras', 'Gula', 'Garam'],
  optionLabel: (s) => s,
  onSelected: (value) {},
  label: 'Nama barang',
  isRequired: true,
)""",
  'MECheckbox': r"""import 'package:mceasy_widget_v2/presentation/atoms/checkbox/me_checkbox.dart';

const MECheckbox(value: true, label: Text('Checkbox'))""",
  'MERadio': r"""import 'package:mceasy_widget_v2/presentation/atoms/radio/me_radio.dart';

const MERadioGroup<String>(
  initialValue: 'a',
  items: [
    MERadio(value: 'a', label: Text('Radio A')),
    MERadio(value: 'b', label: Text('Radio B')),
  ],
)""",
  'MESlider': r"""import 'package:mceasy_widget_v2/presentation/atoms/slider/me_slider.dart';

const SizedBox(
  width: 320,
  child: MESlider(initialValue: 40, max: 100),
)""",
  'MECardShadow': r"""import 'package:mceasy_widget_v2/shared/card_widget.dart';

const MECardShadow(
  width: 160,
  widget: Center(child: Text('Isi kartu')),
)""",
  'MEPopover': r"""import 'package:mceasy_widget_v2/presentation/atoms/button/mceasy_button.dart';
import 'package:mceasy_widget_v2/presentation/molecules/popover/me_popover.dart';

final controller = MEPopoverController(); // dispose() di State.dispose

MEPopover(
  controller: controller,
  popover: (_) => const Text('Isi popover'),
  child: MEButton(label: 'Buka popover', onTap: controller.toggle),
)""",
  'MEProgress': r"""import 'package:mceasy_widget_v2/presentation/atoms/progress/me_progress.dart';

const MEProgress(value: .6)""",
  'MESnackbarContent': r"""import 'package:mceasy_widget_v2/entities/enum.dart';
import 'package:mceasy_widget_v2/presentation/atoms/snackbar/me_snackbar_content.dart';
import 'package:mceasy_widget_v2/presentation/atoms/theme/mceasy_colors.dart';

MESnackbarContent(
  title: 'Info',
  subtitle: 'Pesan tambahan',
  mode: SnackBarMode.info,
  borderColor: Pallets.of(context).primaryBlue100, // wajib non-null
)""",
  'MELoaderCircular': r"""import 'package:mceasy_widget_v2/presentation/atoms/loader/me_loader_circular.dart';

const MELoaderCircular(size: 40)""",
  'MEBadgeLabel': r"""import 'package:mceasy_widget_v2/presentation/atoms/badge/me_badge_label.dart';
import 'package:mceasy_widget_v2/presentation/atoms/theme/mceasy_colors.dart';

MEBadgeLabel(
  label: '12',
  badgeColor: Pallets.of(context).primaryBlue100,
)""",
  'MEAvatarBase': r"""import 'package:mceasy_widget_v2/presentation/atoms/avatar/me_avatar_base.dart';
import 'package:mceasy_widget_v2/presentation/atoms/theme/mceasy_colors.dart';

MEAvatarBase(
  initial: 'AB',
  backgroundColor: Pallets.of(context).primaryBlue100,
  size: 48,
  fontSize: 16,
)""",
  'MESeparator': r"""import 'package:mceasy_widget_v2/presentation/atoms/separator/me_separator.dart';

const MESeparator.horizontal()""",
  'METable': r"""import 'package:mceasy_widget_v2/presentation/organisms/table/me_table.dart';

SizedBox(
  width: double.infinity,
  height: 144,
  child: METable(
    columnCount: 2,
    rowCount: 2,
    header: (c, i) => METableCell.header(child: Text('Kolom $i')),
    builder: (c, v) => METableCell(child: Text('${v.row},${v.column}')),
  ),
)""",
  'METabs': r"""import 'package:mceasy_widget_v2/presentation/molecules/tabs/me_tabs.dart';

SizedBox(
  width: 320,
  child: METabs<int>(value: 1, tabs: const [
    METab(value: 1, child: Text('Satu'), content: Text('Isi satu')),
    METab(value: 2, child: Text('Dua'), content: Text('Isi dua')),
  ]),
)""",
  'METabBar': r"""import 'package:mceasy_widget_v2/presentation/atoms/text/mceasy_text.dart';
import 'package:mceasy_widget_v2/presentation/atoms/text/mceasy_text_type.dart';
import 'package:mceasy_widget_v2/presentation/molecules/tab_bar/me_tab_bar.dart';

METabBar(tabs: [
  for (final n in const ['Overview', 'Vehicles', 'Drivers'])
    METabItem(
      label: n,
      content: Center(child: METext(text: '$n content', type: METextType.p)),
    ),
])""",
  'MEAccordion': r"""import 'package:mceasy_widget_v2/presentation/molecules/accordion/me_accordion.dart';

SizedBox(
  width: 320,
  child: MEAccordion<int>(initialValue: 1, children: const [
    MEAccordionItem(value: 1, title: Text('Satu'), child: Text('Isi satu')),
    MEAccordionItem(value: 2, title: Text('Dua'), child: Text('Isi dua')),
  ]),
)""",
  'MESliderIndicator': r"""import 'package:mceasy_widget_v2/presentation/molecules/slider_indicator/me_slider_indicator.dart';

MESliderIndicator(
  count: 4,
  currentIndex: index,
  onTap: (i) => setState(() => index = i), // opsional
)""",
  'MESwitch': r"""import 'package:mceasy_widget_v2/presentation/atoms/switch/me_switch.dart';

MESwitch(
  value: isOn,
  onChanged: (v) => setState(() => isOn = v),
)""",
  'MEDialog': r"""import 'package:mceasy_widget_v2/presentation/molecules/dialog/me_dialog.dart';
import 'package:mceasy_widget_v2/presentation/molecules/dialog/me_dialog_buttons.dart';

showMEDialog(
  context: context,
  title: const Text('Izinkan MEP mengirim notifikasi?'),
  subtitle: const Text('Notifikasi bisa berupa peringatan, suara dan lencana.'),
  // width / height opsional; default responsive mengikuti layar
  footer: MEDialogButtons(
    outlineText: 'Jangan izinkan',
    primaryText: 'Izinkan',
    onSecondaryTap: () => Navigator.pop(context),
    onPrimaryTap: () => Navigator.pop(context),
  ),
)""",
  'MEListTile': r"""import 'package:mceasy_widget_v2/presentation/molecules/list_tile/me_list_tile.dart';

MEListTile(
  title: const Text('B 7068 TXN'),
  tag: const Text('TN-003'),
  subtitle: const Text('Eko Susilo · Tol Ngawi-Kertosono'),
  status: const Text('Berjalan'),
  caption: const Text('2 jam lalu'),
  statusColor: Pallets.green60, // warna dot + teks status (dari Pallets)
  // trailing opsional; null = disembunyikan
  trailing: MEFavoriteButton(
    value: isFav,
    onChanged: (v) => setState(() => isFav = v),
  ),
  size: MEItemSize.md, // md (default) atau sm
  showDivider: true,
  onTap: () {},
)""",
  'MEFavoriteButton': r"""import 'package:mceasy_widget_v2/presentation/atoms/favorite/me_favorite_button.dart';

MEFavoriteButton(
  value: isFav,
  onChanged: (v) => setState(() => isFav = v),
  size: 24,
)""",
  'MEAppBar': r"""import 'package:mceasy_widget_v2/presentation/molecules/appbar/me_appbar.dart';

Scaffold(
  appBar: MEAppBar(
    title: 'Dashboard',
    subtitle: 'Opsional',
    leading: IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {},
    ),
    trailing: IconButton(
      icon: const Icon(Icons.notifications_outlined),
      onPressed: () {},
    ),
    actions: [
      IconButton(icon: const Icon(Icons.search), onPressed: () {}),
    ],
  ),
  body: const SizedBox.shrink(),
)""",
  'MEBottomNavBar': r"""import 'package:mceasy_widget_v2/presentation/molecules/bottom_nav_bar/me_bottom_nav_bar.dart';

Scaffold(
  bottomNavigationBar: MEBottomNavBar(
    currentIndex: index,
    onTap: (i) => setState(() => index = i),
    items: const [
      MENavItem(icon: Icons.home_outlined, title: 'Home'),
      MENavItem(icon: Icons.map_outlined, title: 'Live View'),
      MENavItem(icon: Icons.bar_chart_outlined, title: 'Reports'),
      MENavItem(icon: Icons.settings_outlined, title: 'Settings'),
    ],
  ),
)""",
  'MEMenubar': r"""import 'package:mceasy_widget_v2/presentation/molecules/menu/me_menubar.dart';
import 'package:mceasy_widget_v2/presentation/molecules/menu/me_context_menu.dart';

MEMenubar(
  selectOnHover: true,
  items: [
    MEMenubarItem(
      child: const Text('File'),
      items: [
        MEContextMenuItem(
          child: const Text('New'),
          trailing: const Text('⌘N'),
          onPressed: () {},
        ),
        MEContextMenuItem(child: const Text('Open'), onPressed: () {}),
      ],
    ),
    MEMenubarItem(
      child: const Text('Edit'),
      items: [MEContextMenuItem(child: const Text('Copy'), onPressed: () {})],
    ),
  ],
)""",
  'MESonner': r"""import 'package:mceasy_widget_v2/presentation/molecules/toast/me_sonner.dart';
import 'package:mceasy_widget_v2/presentation/molecules/toast/me_toast.dart';

// Bungkus aplikasi/halaman satu kali
MESonner(
  visibleToastsAmount: 3,
  alignment: Alignment.bottomRight,
  child: Builder(
    builder: (context) => MEButton(
      label: 'Show Toast',
      onTap: () => MESonner.of(context).show(
        const METoast(
          title: Text('Event created'),
          description: Text('Monday, January 3rd at 6:00pm'),
        ),
      ),
    ),
  ),
)""",
  'METoaster': r"""import 'package:mceasy_widget_v2/presentation/molecules/toast/me_toast.dart';

// Satu toast pada satu waktu
METoaster(
  child: Builder(
    builder: (context) => MEButton(
      label: 'Show Toast',
      onTap: () => METoaster.of(context).show(
        const METoast(
          title: Text('Scheduled: Catch up'),
          description: Text('Friday, February 10, 2023 at 5:57 PM'),
          alignment: Alignment.bottomRight,
          duration: Duration(seconds: 5),
        ),
      ),
    ),
  ),
)

// Varian error
METoast.destructive(
  title: Text('Uh oh! Something went wrong.'),
  description: Text('There was a problem with your request.'),
)""",
  'MESteps': r'''import 'package:mceasy_widget_v2/presentation/molecules/steps/me_steps.dart';

const MESteps(
  currentStep: 1, // 0-based: sebelum = completed, sesudah = pending
  steps: [
    MEStepData(title: Text('Akun'), description: Text('Isi data diri')),
    MEStepData(title: Text('Alamat'), description: Text('Alamat pengiriman')),
    MEStepData(title: Text('Pembayaran')),
  ],
)''',
  'MEScrollTimePicker': r'''import 'package:mceasy_widget_v2/presentation/molecules/time_picker/me_scroll_time_picker.dart';
import 'package:mceasy_widget_v2/presentation/molecules/time_picker/me_time_picker.dart';

SizedBox(
  width: 320,
  child: MEScrollTimePicker(
    initialValue: const METimeOfDay(hour: 9, minute: 30, second: 0),
    showSeconds: false, // true untuk drum detik
    onChanged: (METimeOfDay time) {},
  ),
)''',
  'METimePickerDialog': r'''import 'package:mceasy_widget_v2/presentation/molecules/time_picker/me_time_picker_dialog.dart';

final TimeOfDay? picked = await showMETimePicker(
  context: context,
  initialTime: const TimeOfDay(hour: 9, minute: 20),
  use24HourFormat: false, // true = tanpa AM/PM
); // null bila dialog ditutup tanpa memilih''',
  'MEBreadcrumb': r"""import 'package:mceasy_widget_v2/presentation/molecules/breadcrumb/me_breadcrumb.dart';

MEBreadcrumb(children: [
  MEBreadcrumbLink(onPressed: () {}, child: const Text('Home')),
  const MEBreadcrumbEllipsis(),
  MEBreadcrumbDropdown(
    child: const Text('Components'),
    items: [
      MEBreadcrumbDropMenuItem(onPressed: () {}, child: const Text('Documentation')),
      MEBreadcrumbDropMenuItem(onPressed: () {}, child: const Text('Themes')),
    ],
  ),
  const Text('Breadcrumb'),
])""",
};

/// Nilai knobs dari URL. Knob yang belum disentuh tidak ada di URL → pakai default.
class CodeKnobs {
  const CodeKnobs(this._m);
  final Map<String, String> _m;

  bool flag(String label, bool def) => _m[label] == null ? def : _m[label] == 'true';
  String str(String label, String def) => _m[label] ?? def;

  /// String literal Dart yang aman (kutip, backslash, $).
  static String q(String v) => "'${v.replaceAll(r'\', r'\\').replaceAll("'", r"\'").replaceAll(r'$', r'\$')}'";
}

const _imp = 'package:mceasy_widget_v2/presentation';

/// Snippet yang berubah mengikuti knobs. Label di sini harus sama persis dengan label knob di use case.
final Map<String, String Function(CodeKnobs k)> kDynamicSnippets = {
  'METimePicker': (k) {
    final args = [
      if (!k.flag('Show seconds', true)) 'showSeconds: false',
      if (!k.flag('Enabled', true)) 'enabled: false',
    ];
    final ctor = k.flag('Period (AM/PM)', false) ? 'METimePicker.period' : 'METimePicker';
    final call = args.isEmpty ? 'const $ctor()' : 'const $ctor(\n  ${args.join(',\n  ')},\n)';
    return "import '$_imp/molecules/time_picker/me_time_picker.dart';\n\n$call";
  },
  'MEButton': (k) {
    final ctor = k.str('Variant', 'elevated') == 'outline' ? 'MEButton.outline' : 'MEButton';
    final args = [
      'label: ${CodeKnobs.q(k.str('Label', 'Submit'))}',
      if (k.flag('Leading icon', false)) 'icon: Icons.add',
      'onTap: () {}',
    ];
    return "import '$_imp/atoms/button/mceasy_button.dart';\n\n$ctor(\n  ${args.join(',\n  ')},\n)";
  },
  'MEAlert': (k) {
    final destructive = k.str('Variant', 'primary') == 'destructive';
    final title = k.str('Title', 'Perhatian');
    final desc = k.str('Description', 'Perubahan tersimpan.');
    final args = [
      if (k.flag('Show icon', false)) 'icon: Icon(Icons.info_outline)',
      if (title.isNotEmpty) 'title: Text(${CodeKnobs.q(title)})',
      if (desc.isNotEmpty) 'description: Text(${CodeKnobs.q(desc)})',
    ];
    final hasIcon = k.flag('Show icon', false);
    return "import '$_imp/molecules/alert/me_alert.dart';\n\n${hasIcon ? '' : 'const '}"
        "${destructive ? 'MEAlert.destructive' : 'MEAlert'}(\n  ${args.join(',\n  ')},\n)";
  },
  'MEItem': (k) {
    final variant = k.str('Variant', 'primary');
    final title = k.str('Title', 'B 1234 XYZ — Vehicle');
    final desc = k.str('Description', 'Ahmad Febri · Active');
    final actions = k.flag('Show actions', true);
    final ctor = variant == 'primary' ? 'MEItem' : 'MEItem.$variant';
    final args = [
      if (title.isNotEmpty) 'title: Text(${CodeKnobs.q(title)})',
      if (desc.isNotEmpty) 'description: Text(${CodeKnobs.q(desc)})',
      if (k.flag('Show media', true))
        'media: MEItemMedia.icon(\n    const Icon(Icons.local_shipping_outlined),\n  )',
      if (actions) "actions: const MEChip.primary(label: Text('Active'))",
      if (k.str('Size', 'md') == 'sm') 'size: MEItemSize.sm',
      if (k.flag('Clickable', false)) 'onPressed: () {}',
    ];
    return "import '$_imp/molecules/item/me_item.dart';"
        "${actions ? "\nimport '$_imp/atoms/chip/me_chip.dart';" : ''}\n\n"
        '$ctor(\n  ${args.join(',\n  ')},\n)';
  },
  'MEChip': (k) {
    final variant = k.str('Variant', 'primary');
    final interactive = k.flag('Interactive', false);
    final removable = k.flag('Removable', false);
    final args = [
      'label: Text(${CodeKnobs.q(k.str('Label', 'Active'))})',
      if (interactive) 'selected: ${k.flag('Selected', false)}',
      if (interactive) 'onPressed: () {}',
      if (removable) 'onDeleted: () {}',
    ];
    return "import '$_imp/atoms/chip/me_chip.dart';\n\n${interactive || removable ? '' : 'const '}"
        "MEChip.$variant(\n  ${args.join(',\n  ')},\n)";
  },
  'MEInputField': (k) {
    final hint = k.str('Hint', 'Ketik di sini');
    final multiline = k.flag('Multiline', false);
    final args = [
      if (k.str('Type', 'TEXT') == 'PASSWORD') 'type: MEInputType.PASSWORD',
      if (hint.isNotEmpty) 'hint: ${CodeKnobs.q(hint)}',
      if (k.flag('Prefix icon', false)) 'prefixIcon: Icon(Icons.search)',
      if (k.flag('Required', false)) 'isRequired: true',
      if (!k.flag('Enabled', true)) 'enabled: false',
      if (k.flag('Read only', false)) 'readOnly: true',
      if (multiline) 'minLines: 3',
      if (multiline) 'maxLines: 5',
    ];
    final imports = "import '$_imp/atoms/text_field/me_input_field.dart';"
        "${k.str('Type', 'TEXT') == 'PASSWORD' ? "\nimport '$_imp/atoms/text_field/enum.dart';" : ''}";
    final body = args.isEmpty ? 'const MEInputField()' : 'MEInputField(\n  ${args.join(',\n  ')},\n)';
    return '$imports\n\n$body';
  },
};
