import 'package:flutter/material.dart';

class AurisStatsTable extends StatelessWidget {
  final List<String> columns;
  final List<List<dynamic>> rows;
  final Function(int rowIndex, int colIndex)? onCellTap;

  const AurisStatsTable({
    super.key,
    required this.columns,
    required this.rows,
    this.onCellTap,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowColor: MaterialStateProperty.all(
          Theme.of(context).primaryColor.withOpacity(0.05),
        ),
        columns: columns
            .map((c) => DataColumn(
                  label: Text(
                    c,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ))
            .toList(),
        rows: rows.asMap().entries.map((entry) {
          final rowIndex = entry.key;
          final cells = entry.value;
          return DataRow(
            cells: cells.asMap().entries.map((cellEntry) {
              final colIndex = cellEntry.key;
              final value = cellEntry.value;
              return DataCell(
                Text(value.toString()),
                onTap: onCellTap != null ? () => onCellTap!(rowIndex, colIndex) : null,
              );
            }).toList(),
          );
        }).toList(),
      ),
    );
  }
}
