import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

@module
abstract class AppModule {
  @lazySingleton
  Dio get dio => Dio()
    ..interceptors.add(
      PrettyDioLogger(requestBody: true, responseBody: false, requestHeader: true),
    );
}
