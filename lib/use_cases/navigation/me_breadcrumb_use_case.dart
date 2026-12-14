import 'package:flutter/material.dart';
import 'package:mceasy_widget_v2/presentation/molecules/breadcrumb/me_breadcrumb.dart';

Widget breadcrumb(BuildContext c) => SizedBox(
      height: 160,
      child: Align(
        alignment: Alignment.topCenter,
        child: MEBreadcrumb(children: [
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
        ]),
      ),
    );
