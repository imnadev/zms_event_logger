import 'package:event_logger/data/logger_api.dart';
import 'package:event_logger/data/logger_store.dart';
import 'package:event_logger/domain/model/event_log/event_log.dart';
import 'package:event_logger/domain/model/filter/filter.dart';
import 'package:event_logger/domain/repo/logger_repo.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: LoggerRepo)
class LoggerRepoImpl extends LoggerRepo {
  final LoggerApi _api;
  final LoggerStore _store;

  LoggerRepoImpl(this._api, this._store);

  @override
  Future<List<EventLog>> logs(Filter filter) async {
    await _store.filter.set(filter);

    final requests = List.generate(
      24,
      (index) => fetch(_api, filter, (filter.days - 1) * 24 + index),
    );

    final results = await Future.wait(requests);
    return results.reduce((a, b) => [...a, ...b]);
  }

  @override
  Future<Filter> getFilter() => _store.filter();
}

Future<List<EventLog>> fetch(LoggerApi api, Filter filter, int index) async {
  try {
    final now = DateTime.now();
    final indexed = filter.copyWith(
      start: now.subtract(Duration(hours: index + 1)),
      end: now.subtract(Duration(hours: index)),
    );
    final request = await api.getLogs(indexed);
    final result = <EventLog>[];
    final entries = request.data['logs'] as List;
    print('LENGTH: ${entries.length}');
    for (final entry in entries) {
      final entryTime = DateTime.parse(entry['created_at']);
      final lastEvent = (entry['json_data'] as List<dynamic>).last;
      final lastTime = DateTime.parse(lastEvent['timestamp']);
      final difference = entryTime.difference(lastTime);
      for (final data in entry['json_data']) {
        EventLog eventLog = EventLog.fromJson(data);
        eventLog = eventLog.copyWith(
          timestamp: eventLog.timestamp.add(difference),
        );
        result.add(eventLog);
      }
    }
    return result;
  } catch (e, st) {
    if (kDebugMode) {
      print(e);
      print(st);
    }
  }
  return [];
}
