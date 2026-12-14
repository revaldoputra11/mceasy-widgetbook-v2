import 'package:material_ui/material_ui.dart';
import 'package:mceasy_widget_v2/presentation/atoms/avatar/me_avatar_base.dart';
import 'package:mceasy_widget_v2/presentation/atoms/theme/mceasy_colors.dart';

Widget avatar(BuildContext c) =>
    MEAvatarBase(initial: 'AB', backgroundColor: Pallets.of(c).primaryBlue100, size: 48, fontSize: 16);
