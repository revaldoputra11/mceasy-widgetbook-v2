import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';

import 'brand_mode_addon.dart';
import 'code_addon.dart';
import 'use_cases/v2_use_cases.dart' as u;

void main() => runApp(const McEasyWidgetbook());

WidgetbookComponent _c(String name, WidgetBuilder b) =>
    WidgetbookComponent(name: name, useCases: [WidgetbookUseCase(name: 'Default', builder: b)]);

class McEasyWidgetbook extends StatelessWidget {
  const McEasyWidgetbook({super.key});

  @override
  Widget build(BuildContext context) {
    return Widgetbook.material(
      addons: [
        DeviceFrameAddon(devices: [Devices.ios.iPhone13, Devices.android.samsungGalaxyS20, Devices.ios.iPad], initialDevice: Devices.ios.iPhone13),
        BrandModeAddon(),
        TextScaleAddon(min: 1.0, max: 2.0),
        CodeAddon(),
      ],
      directories: [
        WidgetbookCategory(name: 'Docs', children: [
          _c('Welcome', u.readme),
        ]),
        WidgetbookCategory(name: 'Foundation', children: [
          _c('Pallets', u.pallets),
          // _c('Dark check', u.darkCheck),
          _c('METext', u.text),
        ]),
        WidgetbookCategory(name: 'Buttons', children: [
          _c('MEButton', u.button),
          _c('MEIconButton', u.iconButton),
        ]),
        WidgetbookCategory(name: 'Forms', children: [
          _c('MEInputField', u.inputField),
          _c('METextarea', u.textarea),
          _c('MEInputOTP', u.inputOtp),
          _c('MEAutocompleteField', u.autocomplete),
          _c('MECheckbox', u.checkbox),
          _c('MERadio', u.radio),
          _c('MESlider', u.slider),
          _c('MESwitch', u.switcher),
          _c('MEFavoriteButton', u.favorite),
          _c('METimePicker', u.timePicker),
          _c('MEScrollTimePicker', u.scrollTimePicker),
          _c('METimePickerDialog', u.timePickerDialog),
        ]),
        WidgetbookCategory(name: 'Surfaces', children: [
          _c('MECardShadow', u.card),
          _c('MEPopover', u.popover),
        ]),
        WidgetbookCategory(name: 'Feedback', children: [
          _c('MEAlert', u.alert),
          _c('MEDialog', u.dialog),
          _c('MEMenubar', u.menubar),
          _c('MESonner', u.sonner),
          _c('METoaster', u.toaster),
          _c('MEProgress', u.progress),
          _c('MESnackbarContent', u.snackbar),
          _c('MELoaderCircular', u.loader),
        ]),
        WidgetbookCategory(name: 'Data display', children: [
          _c('MEChip', u.chip),
          _c('MEBadgeLabel', u.badge),
          _c('MEAvatarBase', u.avatar),
          _c('MEItem', u.item),
          _c('MEListTile', u.listTile),
          _c('MESeparator', u.separator),
          _c('METable', u.table),
        ]),
        WidgetbookCategory(name: 'Navigation', children: [
          _c('MEAppBar', u.appBar),
          _c('MEBottomNavBar', u.bottomNavBar),
          _c('METabs', u.tabs),
          _c('METabBar', u.tabBar),
          _c('MESteps', u.steps),
          _c('MESliderIndicator', u.sliderIndicator),
          _c('MEAccordion', u.accordion),
          _c('MEBreadcrumb', u.breadcrumb),
        ]),
      ],
    );
  }
}
