import 'package:collection/collection.dart';
import 'package:event_logger/domain/model/event_log/event_log.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'filter.freezed.dart';
part 'filter.g.dart';

@freezed
class Filter with _$Filter {
  const Filter._();

  const factory Filter({
    @Default({...EventLogType.values}) Set<EventLogType> types,
    @Default(Sort.newest) Sort sort,
    @Default(Host.test) Host host,
    DateTime? start,
    DateTime? end,
    String? username,
    String? password,
    String? driverId,
    String? search,
    @Default(1) int days,
  }) = _Filter;

  factory Filter.fromJson(Map<String, dynamic> json) => _$FilterFromJson(json);

  List<EventLog> apply(List<EventLog> logs) =>
      logs.where((e) => matches(e)).toList().sortedByCompare(
            (e) => e.timestamp,
            (a, b) => sort == Sort.newest ? b.compareTo(a) : a.compareTo(b),
          );

  bool matches(EventLog log) {
    final string = log.toString();
    return types.contains(log.type) &&
        (search == null ||
            search!.split('|').any((query) => string.contains(query)));
  }
}

enum Sort { newest, oldest }

enum Host {
  test('https://testmobile.zmseld.com'),
  production('https://mobile.zmseld.com'),
  test1('https://testmobile.navig8eld.com'),
  production1('https://mobile.navig8eld.com');

  final String baseUrl;

  const Host(this.baseUrl);
}
