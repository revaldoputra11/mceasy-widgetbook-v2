import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mceasy_widget_v2/presentation/atoms/theme/mceasy_theme_data.dart';
import 'package:mceasy_widget_v2/presentation/molecules/appbar/me_appbar.dart';
import 'package:mceasy_widget_v2/presentation/molecules/bottom_nav_bar/me_bottom_nav_bar.dart';

void main() {
  testWidgets('Scaffold in scroll wrapper lays out with bounded box', (t) async {
    await t.pumpWidget(MaterialApp(
      home: METhemeScope(
        data: METhemeFactory.defaultTheme,
        child: Scaffold(
          body: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: 400 - 32,
                height: 700 - 32,
                child: OverflowBox(
                  minWidth: 400, maxWidth: 400, minHeight: 700, maxHeight: 700,
                  child: Scaffold(
                  appBar: const MEAppBar(title: 'Dashboard'),
                  bottomNavigationBar: MEBottomNavBar(
                    currentIndex: 0,
                    onTap: (_) {},
                    items: const [
                      MENavItem(icon: Icons.home, title: 'Home'),
                      MENavItem(icon: Icons.map, title: 'Live'),
                    ],
                  ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    ));
    expect(t.takeException(), isNull);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Dashboard'), findsOneWidget);
  });
}
