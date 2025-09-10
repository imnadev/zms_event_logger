import 'dart:convert';

import 'package:event_logger/common/base/base_store.dart';
import 'package:event_logger/domain/model/filter/filter.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class LoggerStore {
  final filter = BaseStore<Filter>(
    'filter',
    serialize: (value) => jsonEncode(value.toJson()),
    deserialize: (value) =>
        value == null ? const Filter() : Filter.fromJson(jsonDecode(value)),
  );
}
