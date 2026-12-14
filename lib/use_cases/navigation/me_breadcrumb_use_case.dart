import 'package:material_ui/material_ui.dart';
import 'package:mceasy_widget_v2/presentation/molecules/breadcrumb/me_breadcrumb.dart';

Widget breadcrumb(BuildContext c) => SizedBox(
      height: 160,
      child: Align(
        alignment: Alignment.topCenter,
        child: MEBreadcrumb(children: [
          MEBreadcrumbLink(onPressed: () {}, child: const Text('Home')),
          const MEBreadcrumbEllipsis(),
          MEBreadcrumbDropdown(
            items: [
              MEBreadcrumbDropMenuItem(onPressed: () {}, child: const Text('Documentation')),
              MEBreadcrumbDropMenuItem(onPressed: () {}, child: const Text('Themes')),
            ],
            child: const Text('Components'),
          ),
          const Text('Breadcrumb'),
        ]),
      ),
    );
