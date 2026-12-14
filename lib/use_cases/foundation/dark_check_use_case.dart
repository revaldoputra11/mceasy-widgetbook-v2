import 'package:material_ui/material_ui.dart';
import 'package:mceasy_widget_v2/presentation/atoms/button/mceasy_button.dart';
import 'package:mceasy_widget_v2/presentation/atoms/chip/me_chip.dart';
import 'package:mceasy_widget_v2/presentation/atoms/text_field/me_input_field.dart';
import 'package:mceasy_widget_v2/presentation/atoms/theme/mceasy_theme_data.dart';
import 'package:mceasy_widget_v2/presentation/molecules/alert/me_alert.dart';
import 'package:mceasy_widget_v2/presentation/molecules/item/me_item.dart';
import 'package:mceasy_widget_v2/presentation/molecules/time_picker/me_time_picker.dart';
import '../foundation/me_text_use_case.dart';
import '../buttons/me_icon_button_use_case.dart';
import '../forms/me_textarea_use_case.dart';
import '../forms/me_input_otp_use_case.dart';
import '../forms/me_autocomplete_field_use_case.dart';
import '../forms/me_checkbox_use_case.dart';
import '../forms/me_radio_use_case.dart';
import '../forms/me_slider_use_case.dart';
import '../forms/me_scroll_time_picker_use_case.dart';
import '../forms/me_time_picker_dialog_use_case.dart';
import '../surfaces/me_card_shadow_use_case.dart';
import '../surfaces/me_popover_use_case.dart';
import '../feedback/me_progress_use_case.dart';
import '../feedback/me_snackbar_content_use_case.dart';
import '../feedback/me_loader_circular_use_case.dart';
import '../data_display/me_chip_use_case.dart';
import '../data_display/me_badge_label_use_case.dart';
import '../data_display/me_avatar_base_use_case.dart';
import '../data_display/me_separator_use_case.dart';
import '../data_display/me_table_use_case.dart';
import '../navigation/me_tabs_use_case.dart';
import '../navigation/me_tab_bar_use_case.dart';
import '../navigation/me_steps_use_case.dart';
import '../navigation/me_accordion_use_case.dart';
import '../navigation/me_breadcrumb_use_case.dart';

/// Semua widget sekaligus (tanpa knobs) di tema aktif — widget yang tidak ikut tema langsung terlihat.
/// Ganti brand/mode di tab Addons → Theme.
Widget darkCheck(BuildContext c) {
  final muted = METhemeScope.of(c).colorScheme.mutedForeground;
  final items = <(String, Widget)>[
    ('METext', text(c)),
    ('MEButton', Wrap(spacing: 8, children: [MEButton(label: 'Primary', onTap: () {}), MEButton.outline(label: 'Outline', onTap: () {})])),
    ('MEIconButton', iconButtonVariants(c)),
    ('MEInputField', const SizedBox(width: 320, child: MEInputField(hint: 'Ketik di sini'))),
    ('METextarea', textarea(c)),
    ('MEInputOTP', inputOtp(c)),
    ('MEAutocompleteField', autocomplete(c)),
    ('MECheckbox', checkbox(c)),
    ('MERadio', radio(c)),
    ('MESlider', slider(c)),
    ('METimePicker', const METimePicker(initialValue: METimeOfDay(hour: 9, minute: 0, second: 0))),
    ('MEScrollTimePicker', scrollTimePicker(c)),
    ('METimePickerDialog', timePickerDialog(c)),
    ('MECardShadow', card(c)),
    ('MEPopover', popover(c)),
    ('MEAlert', const SizedBox(width: 320, child: Column(children: [
      MEAlert(title: Text('Alert'), description: Text('Mengikuti tema')),
      SizedBox(height: 8),
      MEAlert.destructive(title: Text('Alert destructive')),
    ]))),
    ('MEProgress', progress(c)),
    ('MESnackbarContent', snackbar(c)),
    ('MELoaderCircular', loader(c)),
    ('MEChip', chipSamples()),
    ('MEBadgeLabel', badge(c)),
    ('MEAvatarBase', avatar(c)),
    ('MEItem', SizedBox(width: 360, child: MEItem(
      title: const Text('B 1234 XYZ — Vehicle'),
      description: const Text('Ahmad Febri · Active'),
      media: MEItemMedia.icon(const Icon(Icons.local_shipping_outlined)),
      actions: const MEChip.primary(label: Text('Active')),
    ))),
    ('MESeparator', separator(c)),
    ('METable', table(c)),
    ('METabs', tabs(c)),
    ('METabBar', tabBar(c)),
    ('MESteps', steps(c)),
    ('MEAccordion', accordion(c)),
    ('MEBreadcrumb', breadcrumb(c)),
  ];
  return Wrap(spacing: 24, runSpacing: 24, children: [
    for (final (name, w) in items)
      SizedBox(
        width: 360,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(name, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: muted)),
          const SizedBox(height: 8),
          w,
        ]),
      ),
  ]);
}
