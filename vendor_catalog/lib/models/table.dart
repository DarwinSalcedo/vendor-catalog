enum TableStatus { available, occupied, reserved }

class TableModel {
  final String id;
  final String label;
  final TableStatus status;

  const TableModel({
    required this.id,
    required this.label,
    this.status = TableStatus.available,
  });

  TableModel copyWith({
    String? id,
    String? label,
    TableStatus? status,
  }) {
    return TableModel(
      id: id ?? this.id,
      label: label ?? this.label,
      status: status ?? this.status,
    );
  }
}
