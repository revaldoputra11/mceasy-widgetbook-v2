import 'package:material_ui/material_ui.dart';
import 'package:mceasy_widget_v2/presentation/organisms/table/me_table.dart';

Widget table(BuildContext c) => SizedBox(
      width: double.infinity,
      height: 144,
      child: METable(
        columnCount: 2,
        rowCount: 2,
        header: (c, i) => METableCell.header(child: Text('Kolom $i')),
        builder: (c, v) => METableCell(child: Text('${v.row},${v.column}')),
      ),
    );
