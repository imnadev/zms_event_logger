import 'package:dio/dio.dart';
import 'package:event_logger/domain/model/filter/filter.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';

@lazySingleton
class LoggerApi {
  final Dio _dio;

  LoggerApi(this._dio);

  Future<Response> getLogs(Filter filter) {
    return _dio.get(
      '${filter.host.baseUrl}/event-log/get-logs',
      options: Options(
        headers: {
          'username': filter.username,
          'password': filter.password,
        },
      ),
      queryParameters: {
        'driver_id': filter.driverId,
        'start': filter.start == null
            ? null
            : DateFormat('yyyy-MM-dd HH:mm:ss').format(filter.start!),
        'end': filter.end == null
            ? null
            : DateFormat('yyyy-MM-dd HH:mm:ss').format(filter.end!),
      }..removeWhere((key, value) => value == null),
    );
  }
}
