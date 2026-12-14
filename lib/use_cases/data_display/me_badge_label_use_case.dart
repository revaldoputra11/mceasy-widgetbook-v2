import 'package:material_ui/material_ui.dart';
import 'package:mceasy_widget_v2/presentation/atoms/badge/me_badge_label.dart';
import 'package:mceasy_widget_v2/presentation/atoms/theme/mceasy_colors.dart';

Widget badge(BuildContext c) => UnconstrainedBox(child: MEBadgeLabel(label: '12', badgeColor: Pallets.of(c).primaryBlue100));
