import 'package:intl/intl.dart';

final dateFormat = DateFormat('yyyy-MM-ddTHH:mm:ss');

DateTime? dateTimeFromJson(String? timestamp) {
  if (timestamp == null) return null;
  return dateFormat.parse(timestamp);
}

String? dateTimeToJson(DateTime? date) {
  if (date == null) return null;
  final format = DateFormat('yyyy-MM-dd');

  return format.format(date);
}
