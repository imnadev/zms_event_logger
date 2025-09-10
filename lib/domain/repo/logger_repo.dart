import 'package:event_logger/domain/model/event_log/event_log.dart';
import 'package:event_logger/domain/model/filter/filter.dart';

abstract class LoggerRepo {
  Future<List<EventLog>> logs(Filter filter);

  Future<Filter> getFilter();
}