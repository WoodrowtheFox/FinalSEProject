class JobRow {
  final Map<dynamic, dynamic> data;

  JobRow(this.data);

  String getValue(String column) => data[column]?.toString() ?? '';
}