import 'package:material_ui/material_ui.dart';
import 'package:mceasy_widget_v2/entities/enum.dart';
import 'package:mceasy_widget_v2/presentation/atoms/snackbar/me_snackbar_content.dart';
import 'package:mceasy_widget_v2/presentation/atoms/theme/mceasy_colors.dart';

Widget snackbar(BuildContext c) => SizedBox(width: 320, child: Column(children: [
      MESnackbarContent(
          title: 'Info', subtitle: 'Mode info memakai primaryBlue', mode: SnackBarMode.info, borderColor: Pallets.of(c).primaryBlue100),
      const SizedBox(height: 8),
      const MESnackbarContent(title: 'Sukses', mode: SnackBarMode.success, borderColor: Pallets.green100),
    ]));
